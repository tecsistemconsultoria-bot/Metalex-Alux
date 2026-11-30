#Include "Protheus.ch"
#Include "TopConn.ch"

/*/{Protheus.doc} MLMONJOB
=====================================================================
 Autor       : Vinicius
 Ultima Att  : 30/11/2026
 Consultoria : fixsystem
 Uso         : Metalex
 Tipo        : Job
 Rotina      : Módulos Metalex
 Função      : MLMONJOB
 Info        : Job do Monitoramento de Ligas (tela U_MLMONLIG).
               Roda a cada minuto (Schedule). Para cada monitoramento
               ATIVO (ZA1_STATUS = "1"):
                 1) Se a data base chegou na Data de Vigência (ZA1_VIGENC),
                    suspende o monitoramento (ZA1_STATUS = "2") e não envia
                    mais e-mail.
                 2) Senão, busca as Ordens de Produção (SC2) cujo produto
                    (SB1) tem a mesma Liga (B1_XGRLIGA) e Bitola (B1_XBITOLA),
                    emitidas a partir da data de inclusão do monitoramento,
                    e grava as que ainda não estão na grid (ZA2).
                 3) Só envia e-mail quando entrou OP nova na grid. O e-mail
                    lista todos os itens, com as OPs novas destacadas.
=====================================================================

 FASE DE TESTE
   Executar pelo SmartClient informando como programa inicial: U_MLMONJOB
   O ambiente é aberto com RpcSetEnv na empresa/filial abaixo
   (constantes EMP_JOB / FIL_JOB). Depois, cadastrar no Schedule.

 PARÂMETRO (SX6)
   MV_XMONMAI  C  E-mails que recebem o aviso diário, separados por "|"
                  Ex.: nicolas@email.com|fulano@email.com
                  Se não existir ou estiver vazio, o e-mail não é enviado.

 PARÂMETROS DE E-MAIL USADOS (padrão Protheus)
   MV_RELSERV (servidor:porta), MV_RELACNT, MV_RELPSW, MV_RELFROM,
   MV_RELAUTH, MV_RELSSL, MV_RELTLS

@type  User Function
@since  30/11/2026
@version 1.0
/*/

// Empresa e filial usadas na fase de teste (SmartClient + RpcSetEnv)
#Define EMP_JOB      "01"
#Define FIL_JOB      "0201"

User Function MLMONJOB(aParam)
    Local lAbriuAmb := .F.
    Local cEmpJob   := EMP_JOB
    Local cFilJob   := FIL_JOB

    // Quando vier do Schedule, a empresa/filial chegam em aParam
    If ValType(aParam) == "A" .And. Len(aParam) >= 2
        cEmpJob := aParam[1]
        cFilJob := aParam[2]
    EndIf

    // Sem ambiente aberto (SmartClient direto ou Schedule): abre com RpcSetEnv
    If Select("SX2") == 0
        RpcSetType(3) // não consome licença
        RpcSetEnv(cEmpJob, cFilJob, , , "PCP", "MLMONJOB", {"ZA1", "ZA2", "SC2", "SB1"})
        lAbriuAmb := .T.
    EndIf

    ConOut("[MLMONJOB] " + DToC(Date()) + " " + Time() + " - Início do processamento")

    MLProcessa()

    ConOut("[MLMONJOB] " + DToC(Date()) + " " + Time() + " - Fim do processamento")

    If lAbriuAmb
        RpcClearEnv()
    EndIf

Return Nil

/*/{Protheus.doc} MLProcessa
Percorre os monitoramentos ativos e executa as 3 etapas
/*/
Static Function MLProcessa()
    Local cAliasZA1 := GetNextAlias()
    Local cQuery    := ""
    Local nNovas    := 0
    Local cUltAntes := ""
    Local cResumo   := ""

    cQuery := "SELECT ZA1.R_E_C_N_O_ AS RECZA1 "
    cQuery += "  FROM " + RetSqlName("ZA1") + " ZA1 "
    cQuery += " WHERE ZA1.ZA1_FILIAL = '" + xFilial("ZA1") + "' "
    cQuery += "   AND ZA1.ZA1_STATUS = '1' "
    cQuery += "   AND ZA1.D_E_L_E_T_ = ' ' "
    cQuery += " ORDER BY ZA1.ZA1_NUM "
    cQuery := ChangeQuery(cQuery)

    MPSysOpenQuery(cQuery, cAliasZA1)

    While !(cAliasZA1)->(Eof())
        ZA1->(DbGoTo((cAliasZA1)->RECZA1))

        // 1) Vigência atingida: suspende e não envia mais e-mail
        If dDataBase >= ZA1->ZA1_VIGENC
            If RecLock("ZA1", .F.)
                ZA1->ZA1_STATUS := "2"
                ZA1->(MsUnlock())
            EndIf

            cResumo += "Monitoramento " + ZA1->ZA1_NUM + ": vigência atingida (" + DToC(ZA1->ZA1_VIGENC) + ") - SUSPENSO" + CRLF
            ConOut("[MLMONJOB] Monitoramento " + ZA1->ZA1_NUM + " - vigência atingida, suspenso")

            (cAliasZA1)->(DbSkip())
            Loop
        EndIf

        // 2) Grava na grid as OPs novas da Liga + Bitola
        //    (guarda o último item antes de gravar, para destacar as novas no e-mail)
        cUltAntes := MLUltItem(ZA1->ZA1_NUM)
        nNovas    := MLGravaOPs()

        // 3) E-mail só quando entrou OP nova
        If nNovas > 0
            MLEnviaAviso(nNovas, cUltAntes)
        EndIf

        cResumo += "Monitoramento " + ZA1->ZA1_NUM + ": " + cValToChar(nNovas) + " OP(s) nova(s)" + ;
                   IIf(nNovas > 0, " - e-mail enviado", "") + CRLF
        ConOut("[MLMONJOB] Monitoramento " + ZA1->ZA1_NUM + " - " + cValToChar(nNovas) + " OP(s) nova(s)")

        (cAliasZA1)->(DbSkip())
    EndDo

    (cAliasZA1)->(DbCloseArea())

    // Fase de teste pelo SmartClient: mostra o resumo na tela
    If !IsBlind()
        MsgInfo(IIf(Empty(cResumo), "Nenhum monitoramento ativo.", cResumo), "Monitoramento de Ligas - Job")
    EndIf

Return Nil

/*/{Protheus.doc} MLGravaOPs
Busca as OPs da Liga + Bitola do monitoramento posicionado (ZA1)
e grava na ZA2 as que ainda não existem. Retorna a quantidade gravada.
/*/
Static Function MLGravaOPs()
    Local cAliasOP := GetNextAlias()
    Local cQuery   := ""
    Local cBitola  := AllTrim(ZA1->ZA1_BITOLA)
    Local cItem    := ""
    Local nGravou  := 0

    // A Bitola no SB1 é numérica (B1_XBITOLA N 2). Só aceita bitola com dígitos,
    // para um texto inválido não virar 0 e trazer produtos com bitola zerada
    If Empty(cBitola) .Or. cValToChar(Val(cBitola)) <> cBitola
        ConOut("[MLMONJOB] Monitoramento " + ZA1->ZA1_NUM + " - Bitola inválida: " + cBitola)
        Return 0
    EndIf

    // Banco MSSQL: concatenação com "+"
    cQuery := "SELECT SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN, SC2.C2_EMISSAO, SC2.C2_DATRF "
    cQuery += "  FROM " + RetSqlName("SC2") + " SC2 "
    cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
    cQuery += "    ON SB1.B1_FILIAL  = '" + xFilial("SB1") + "' "
    cQuery += "   AND SB1.B1_COD     = SC2.C2_PRODUTO "
    cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
    cQuery += " WHERE SC2.C2_FILIAL  = '" + xFilial("SC2") + "' "
    cQuery += "   AND SC2.C2_EMISSAO >= '" + DToS(ZA1->ZA1_EMISSA) + "' "
    cQuery += "   AND SC2.D_E_L_E_T_ = ' ' "
    cQuery += "   AND SB1.B1_XGRLIGA = '" + ZA1->ZA1_LIGA + "' "
    cQuery += "   AND SB1.B1_XBITOLA = " + cBitola + " "
    cQuery += "   AND NOT EXISTS ( SELECT 1 FROM " + RetSqlName("ZA2") + " ZA2 "
    cQuery += "                     WHERE ZA2.ZA2_FILIAL = '" + xFilial("ZA2") + "' "
    cQuery += "                       AND ZA2.ZA2_NUM    = '" + ZA1->ZA1_NUM + "' "
    cQuery += "                       AND ZA2.ZA2_PROGRA = SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN "
    cQuery += "                       AND ZA2.D_E_L_E_T_ = ' ' ) "
    cQuery += " ORDER BY SC2.C2_EMISSAO, SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN "
    cQuery := ChangeQuery(cQuery)

    MPSysOpenQuery(cQuery, cAliasOP)

    If !(cAliasOP)->(Eof())
        cItem := MLUltItem(ZA1->ZA1_NUM)
    EndIf

    While !(cAliasOP)->(Eof())
        cItem := Soma1(cItem)

        If RecLock("ZA2", .T.)
            ZA2->ZA2_FILIAL := xFilial("ZA2")
            ZA2->ZA2_NUM    := ZA1->ZA1_NUM
            ZA2->ZA2_ITEM   := cItem
            ZA2->ZA2_PROGRA := (cAliasOP)->(C2_NUM + C2_ITEM + C2_SEQUEN)
            ZA2->ZA2_DATA   := SToD((cAliasOP)->C2_EMISSAO)
            ZA2->ZA2_STATUS := IIf(Empty((cAliasOP)->C2_DATRF), "OP Aberta", "OP Encerrada")
            ZA2->(MsUnlock())
            nGravou++
        EndIf

        (cAliasOP)->(DbSkip())
    EndDo

    (cAliasOP)->(DbCloseArea())

Return nGravou

/*/{Protheus.doc} MLUltItem
Retorna o último ZA2_ITEM gravado para o monitoramento (ou "00")
/*/
Static Function MLUltItem(cNum)
    Local cUlt     := StrZero(0, TamSX3("ZA2_ITEM")[1])
    Local aAreaZA2 := ZA2->(GetArea())

    ZA2->(DbSetOrder(1)) // ZA2_FILIAL+ZA2_NUM+ZA2_ITEM
    If ZA2->(DbSeek(xFilial("ZA2") + cNum))
        While !ZA2->(Eof()) .And. ZA2->(ZA2_FILIAL + ZA2_NUM) == xFilial("ZA2") + cNum
            cUlt := ZA2->ZA2_ITEM
            ZA2->(DbSkip())
        EndDo
    EndIf

    RestArea(aAreaZA2)
Return cUlt

/*/{Protheus.doc} MLEnviaAviso
Monta o e-mail (HTML) com todos os itens da grid do monitoramento posicionado.
Os itens gravados nesta execução (ZA2_ITEM maior que cUltAntes) ficam destacados.
/*/
Static Function MLEnviaAviso(nNovas, cUltAntes)
    Local cPara    := MLDestinos()
    Local cAssunto := "Monitoramento de Ligas " + ZA1->ZA1_NUM + " - Liga " + AllTrim(ZA1->ZA1_LIGA) + ;
                      " / Bitola " + AllTrim(ZA1->ZA1_BITOLA)
    Local cHtml    := ""
    Local aAreaZA2 := ZA2->(GetArea())

    cHtml := '<html><body style="font-family:Arial; font-size:12px;">'
    cHtml += '<h3>Monitoramento de Ligas ' + ZA1->ZA1_NUM + '</h3>'
    cHtml += '<p><b>Liga:</b> ' + AllTrim(ZA1->ZA1_LIGA) + ' &nbsp; <b>Bitola:</b> ' + AllTrim(ZA1->ZA1_BITOLA) + ;
             ' &nbsp; <b>Incluído em:</b> ' + DToC(ZA1->ZA1_EMISSA) + ' &nbsp; <b>Vigência:</b> ' + DToC(ZA1->ZA1_VIGENC) + ;
             ' &nbsp; <b>Por:</b> ' + AllTrim(ZA1->ZA1_USER) + '</p>'
    cHtml += '<p>OPs novas: <b>' + cValToChar(nNovas) + '</b> (destacadas em amarelo)</p>'

    cHtml += '<table border="1" cellpadding="4" cellspacing="0" style="border-collapse:collapse; font-size:12px;">'
    cHtml += '<tr style="background-color:#C00000; color:#FFFFFF;"><th>Item</th><th>Programação (OP)</th><th>Data</th><th>Status</th></tr>'

    ZA2->(DbSetOrder(1)) // ZA2_FILIAL+ZA2_NUM+ZA2_ITEM
    If ZA2->(DbSeek(xFilial("ZA2") + ZA1->ZA1_NUM))
        While !ZA2->(Eof()) .And. ZA2->(ZA2_FILIAL + ZA2_NUM) == xFilial("ZA2") + ZA1->ZA1_NUM
            // OP gravada nesta execução: linha destacada
            cHtml += IIf(ZA2->ZA2_ITEM > cUltAntes, '<tr style="background-color:#FFF2CC; font-weight:bold;">', '<tr>')
            cHtml += '<td>' + ZA2->ZA2_ITEM + '</td><td>' + AllTrim(ZA2->ZA2_PROGRA) + '</td><td>' + ;
                     DToC(ZA2->ZA2_DATA) + '</td><td>' + AllTrim(ZA2->ZA2_STATUS) + '</td></tr>'
            ZA2->(DbSkip())
        EndDo
    EndIf

    cHtml += '</table>'

    cHtml += '<p style="color:#808080;">E-mail automático - Protheus (MLMONJOB). Não responda.</p>'
    cHtml += '</body></html>'

    RestArea(aAreaZA2)

    If Empty(cPara)
        ConOut("[MLMONJOB] Parâmetro MV_XMONMAI vazio ou inexistente - e-mail não enviado")
    Else
        MLEnvMail(cPara, cAssunto, cHtml)
    EndIf

Return Nil

/*/{Protheus.doc} MLDestinos
Lê o parâmetro MV_XMONMAI (e-mails separados por "|") e devolve
a lista no formato aceito pelo TMailMessage (separada por ";")
/*/
Static Function MLDestinos()
    Local cParam  := AllTrim(SuperGetMV("MV_XMONMAI", .F., ""))
    Local aEmails := StrTokArr(cParam, "|")
    Local cPara   := ""
    Local nX      := 0

    For nX := 1 To Len(aEmails)
        If !Empty(AllTrim(aEmails[nX]))
            cPara += IIf(Empty(cPara), "", ";") + AllTrim(aEmails[nX])
        EndIf
    Next nX

Return cPara

/*/{Protheus.doc} MLEnvMail
Envia e-mail HTML usando os parâmetros padrão de e-mail do Protheus (MV_REL*)
/*/
Static Function MLEnvMail(cPara, cAssunto, cHtml)
    Local oServer  := TMailManager():New()
    Local oMessage := TMailMessage():New()
    Local cServer  := AllTrim(SuperGetMV("MV_RELSERV", .F., ""))
    Local cConta   := AllTrim(SuperGetMV("MV_RELACNT", .F., ""))
    Local cSenha   := AllTrim(SuperGetMV("MV_RELPSW" , .F., ""))
    Local cDe      := AllTrim(SuperGetMV("MV_RELFROM", .F., ""))
    Local lAuth    := SuperGetMV("MV_RELAUTH", .F., .F.)
    Local lSSL     := SuperGetMV("MV_RELSSL" , .F., .F.)
    Local lTLS     := SuperGetMV("MV_RELTLS" , .F., .F.)
    Local nPorta   := 25
    Local nErro    := 0
    Local lRet     := .F.

    If Empty(cServer)
        ConOut("[MLMONJOB] Parâmetro MV_RELSERV vazio - e-mail não enviado")
        Return .F.
    EndIf

    // MV_RELSERV pode vir como "servidor:porta"
    If ":" $ cServer
        nPorta  := Val(SubStr(cServer, At(":", cServer) + 1))
        cServer := SubStr(cServer, 1, At(":", cServer) - 1)
    EndIf

    If Empty(cDe)
        cDe := cConta
    EndIf

    oServer:SetUseSSL(lSSL)
    oServer:SetUseTLS(lTLS)
    oServer:Init("", cServer, cConta, cSenha, 0, nPorta)
    oServer:SetSMTPTimeout(60)

    nErro := oServer:SMTPConnect()
    If nErro <> 0
        ConOut("[MLMONJOB] Erro ao conectar no SMTP: " + oServer:GetErrorString(nErro))
        Return .F.
    EndIf

    If lAuth
        nErro := oServer:SMTPAuth(cConta, cSenha)
        If nErro <> 0
            ConOut("[MLMONJOB] Erro na autenticação SMTP: " + oServer:GetErrorString(nErro))
            oServer:SMTPDisconnect()
            Return .F.
        EndIf
    EndIf

    oMessage:Clear()
    oMessage:cFrom    := cDe
    oMessage:cTo      := cPara
    oMessage:cSubject := cAssunto
    oMessage:cBody    := cHtml
    oMessage:MsgBodyType("text/html")

    nErro := oMessage:Send(oServer)
    If nErro <> 0
        ConOut("[MLMONJOB] Erro ao enviar e-mail: " + oServer:GetErrorString(nErro))
    Else
        ConOut("[MLMONJOB] E-mail enviado para " + cPara + " - " + cAssunto)
        lRet := .T.
    EndIf

    oServer:SMTPDisconnect()

Return lRet
