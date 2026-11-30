#Include "Protheus.ch"
#Include "FWMVCDef.ch"

/*/{Protheus.doc} MLMONLIG
=====================================================================
 Autor       : Vinicius
 Ultima Att  : 30/11/2026
 Consultoria : fixsystem
 Uso         : Metalex
 Tipo        : Tela (MVC)
 Rotina      : Módulos Metalex
 Função      : MLMONLIG
 Info        : Solicitação de Monitoramento de Ligas. Tela no padrão da
               Solicitação de Compras (browse com legenda + cabeçalho +
               grid de itens), desenvolvida em MVC.
               Legenda:
                 Verde    -> Monitoramento Ativo     (ZA1_STATUS = "1")
                 Vermelho -> Monitoramento Suspenso  (ZA1_STATUS = "2")
=====================================================================

@type  User Function
@since  27/11/2026
@version 1.0

=====================================================================
 DICIONÁRIO DE DADOS (criar via Configurador - SIGACFG)
=====================================================================
 SX2
   ZA1 - Monitoramento de Ligas - Cabeçalho   (Modo: Compartilhado/Exclusivo conforme empresa)
   ZA2 - Monitoramento de Ligas - Itens

 SX3 - ZA1 (Cabeçalho)
   Campo       Tipo Tam Título         Obrig. Observação
   ZA1_FILIAL   C    *  Filial          -     Padrão filial
   ZA1_NUM      C    6  Número          Sim   Visual (numeração GetSXENum feita no ModelDef, não usar Inic.Padrão no SX3)
   ZA1_LIGA     C    5  Liga            Sim   Texto livre
   ZA1_BITOLA   C    5  Bitola          Sim   Texto livre
   ZA1_STATUS   C    1  Status          Sim   Combo: 1=Ativo;2=Suspenso  Inic.Padrão: "1" / Visual
   ZA1_EMISSA   D    8  Dt. Inclusão    -     Inic.Padrão: dDataBase / Visual
   ZA1_USER     C   25  Usuário         -     Inic.Padrão: cUserName / Visual
   ZA1_VIGENC   D    8  Dt. Vigência    Sim   A partir desta data o job suspende o monitoramento
                                              e não envia mais e-mail (inicializada no ModelDef
                                              com data base + 7 dias; Browse = Sim)

 SX3 - ZA2 (Itens) - preenchida automaticamente, nunca editada pelo usuário
   Campo       Tipo Tam Título         Obrig. Observação
   ZA2_FILIAL   C    *  Filial          -     Padrão filial
   ZA2_NUM      C    6  Número          Não   Relacionamento com ZA1_NUM (não usado no browse)
   ZA2_ITEM     C    2  Item            Não   Sequencial preenchido pelo processo automático / Visual
   ZA2_PROGRA   C   12  Programação     Não   Texto livre / Visual
   ZA2_DATA     D    8  Data            Não   Visual
   ZA2_STATUS   C   20  Status          -     Texto livre / Visual

 SIX (Índices)
   ZA1 Ordem 1: ZA1_FILIAL+ZA1_NUM
   ZA1 Ordem 2: ZA1_FILIAL+ZA1_LIGA+ZA1_BITOLA
   ZA2 Ordem 1: ZA2_FILIAL+ZA2_NUM+ZA2_ITEM

 Menu: incluir a rotina U_MLMONLIG no módulo Módulos Metalex
=====================================================================
/*/
User Function MLMONLIG()
    Local oBrowse := FWMBrowse():New()

    oBrowse:SetAlias("ZA1")
    oBrowse:SetDescription("Solicitação de Monitoramento de Ligas")

    // Legendas (mesmo comportamento da Solicitação de Compras)
    oBrowse:AddLegend("ZA1->ZA1_STATUS == '1'", "GREEN", "Monitoramento Ativo")
    oBrowse:AddLegend("ZA1->ZA1_STATUS == '2'", "RED"  , "Monitoramento Suspenso")

    oBrowse:Activate()
Return Nil

/*/{Protheus.doc} MenuDef
Opções do menu (aRotina)
/*/
Static Function MenuDef()
    Local aRotina := {}

    ADD OPTION aRotina TITLE "Pesquisar"          ACTION "PesqBrw"           OPERATION 1 ACCESS 0
    ADD OPTION aRotina TITLE "Visualizar"         ACTION "VIEWDEF.MLMONLIG"  OPERATION 2 ACCESS 0
    ADD OPTION aRotina TITLE "Incluir"            ACTION "VIEWDEF.MLMONLIG"  OPERATION 3 ACCESS 0
    ADD OPTION aRotina TITLE "Alterar"            ACTION "VIEWDEF.MLMONLIG"  OPERATION 4 ACCESS 0
    ADD OPTION aRotina TITLE "Excluir"            ACTION "VIEWDEF.MLMONLIG"  OPERATION 5 ACCESS 0
    ADD OPTION aRotina TITLE "Suspender/Reativar" ACTION "U_MLLIGSUS()"       OPERATION 2 ACCESS 0
    ADD OPTION aRotina TITLE "Legenda"            ACTION "U_MLLIGLEG()"       OPERATION 2 ACCESS 0

Return aRotina

/*/{Protheus.doc} ModelDef
Modelo de dados: Cabeçalho (ZA1) x Itens (ZA2)
/*/
Static Function ModelDef()
    Local oStruZA1 := FWFormStruct(1, "ZA1")
    Local oStruZA2 := FWFormStruct(1, "ZA2")
    Local oModel   := Nil

    // Inicializadores e bloqueios dos campos de controle do cabeçalho
    oStruZA1:SetProperty("ZA1_NUM"   , MODEL_FIELD_INIT, {|| GetSXENum("ZA1", "ZA1_NUM") })
    oStruZA1:SetProperty("ZA1_STATUS", MODEL_FIELD_INIT, {|| "1" })
    oStruZA1:SetProperty("ZA1_NUM"   , MODEL_FIELD_WHEN, {|| .F. })
    oStruZA1:SetProperty("ZA1_STATUS", MODEL_FIELD_WHEN, {|| .F. })
    oStruZA1:SetProperty("ZA1_EMISSA", MODEL_FIELD_WHEN, {|| .F. })
    oStruZA1:SetProperty("ZA1_USER"  , MODEL_FIELD_WHEN, {|| .F. })

    // Liga e Bitola obrigatórios
    oStruZA1:SetProperty("ZA1_LIGA"  , MODEL_FIELD_OBRIGAT, .T.)
    oStruZA1:SetProperty("ZA1_BITOLA", MODEL_FIELD_OBRIGAT, .T.)

    // Data de vigência: obrigatória, sugere data base + 7 dias (o usuário pode alterar)
    oStruZA1:SetProperty("ZA1_VIGENC", MODEL_FIELD_INIT   , {|| dDataBase + 7 })
    oStruZA1:SetProperty("ZA1_VIGENC", MODEL_FIELD_OBRIGAT, .T.)

    // Grid de itens é preenchida automaticamente: nenhum campo obrigatório na tela
    oStruZA2:SetProperty("ZA2_PROGRA", MODEL_FIELD_OBRIGAT, .F.)
    oStruZA2:SetProperty("ZA2_DATA"  , MODEL_FIELD_OBRIGAT, .F.)

    // Chave da grid: ZA2_NUM é preenchido pela relação (SetRelation) só na gravação
    // e ZA2_ITEM vem do processo automático, por isso não podem ser obrigatórios na tela
    oStruZA2:SetProperty("ZA2_NUM"   , MODEL_FIELD_OBRIGAT, .F.)
    oStruZA2:SetProperty("ZA2_ITEM"  , MODEL_FIELD_OBRIGAT, .F.)

    // ID do modelo diferente do nome do fonte (evita conflito com ponto de entrada)
    oModel := MPFormModel():New("MLMONLGM", /*bPre*/, {|oMdl| MLTudOk(oMdl)}, /*bCommit*/, /*bCancel*/)

    oModel:AddFields("ZA1MASTER", /*cOwner*/, oStruZA1)
    oModel:AddGrid("ZA2DETAIL", "ZA1MASTER", oStruZA2, /*bLinePre*/, /*bLinePost*/)

    oModel:SetRelation("ZA2DETAIL", { ;
        {"ZA2_FILIAL", "xFilial('ZA2')"}, ;
        {"ZA2_NUM"   , "ZA1_NUM"} }, ZA2->(IndexKey(1)))

    oModel:GetModel("ZA2DETAIL"):SetUniqueLine({"ZA2_ITEM"})
    // Grid somente visualização: o usuário não inclui, altera nem exclui linhas
    oModel:GetModel("ZA2DETAIL"):SetOptional(.T.)
    oModel:GetModel("ZA2DETAIL"):SetNoInsertLine(.T.)
    oModel:GetModel("ZA2DETAIL"):SetNoUpdateLine(.T.)
    oModel:GetModel("ZA2DETAIL"):SetNoDeleteLine(.T.)

    oModel:SetPrimaryKey({"ZA1_FILIAL", "ZA1_NUM"})
    oModel:SetDescription("Solicitação de Monitoramento de Ligas")
    oModel:GetModel("ZA1MASTER"):SetDescription("Liga / Bitola")
    oModel:GetModel("ZA2DETAIL"):SetDescription("Programações")

    // Não permite alterar monitoramento suspenso
    oModel:SetVldActivate({|oMdl| MLVldAct(oMdl)})

Return oModel

/*/{Protheus.doc} ViewDef
Interface: cabeçalho superior (Número, Liga, Bitola, Status, Data, Usuário) e grid inferior (itens)
/*/
Static Function ViewDef()
    Local oModel   := FWLoadModel("MLMONLIG")
    // Cabeçalho: mostra todos os campos, menos a filial (Número, Status, Data e Usuário ficam só para visualização)
    Local oStruZA1 := FWFormStruct(2, "ZA1", {|cCampo| !(AllTrim(cCampo) $ "ZA1_FILIAL")})
    Local oStruZA2 := FWFormStruct(2, "ZA2", {|cCampo| !(AllTrim(cCampo) $ "ZA2_FILIAL|ZA2_NUM")})
    Local oView    := FWFormView():New()

    oView:SetModel(oModel)

    oView:AddField("VIEW_ZA1", oStruZA1, "ZA1MASTER")
    oView:AddGrid("VIEW_ZA2" , oStruZA2, "ZA2DETAIL")

    // Layout: parte superior (cabeçalho) e inferior (itens)
    oView:CreateHorizontalBox("SUPERIOR", 25)
    oView:CreateHorizontalBox("INFERIOR", 75)

    oView:SetOwnerView("VIEW_ZA1", "SUPERIOR")
    oView:SetOwnerView("VIEW_ZA2", "INFERIOR")

    oView:EnableTitleView("VIEW_ZA1", "Liga / Bitola")
    oView:EnableTitleView("VIEW_ZA2", "Programações do Monitoramento")

    oView:SetCloseOnOk({|| .T.})

Return oView

/*/{Protheus.doc} MLVldAct
Valida ativação do modelo: bloqueia alteração de monitoramento suspenso
/*/
Static Function MLVldAct(oModel)
    Local lRet := .T.

    If oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. ZA1->ZA1_STATUS == "2"
        Help(" ", 1, "MLMONLIG", , "Monitoramento suspenso não pode ser alterado.", 1, 0, , , , , , ;
             {"Utilize a opção 'Suspender/Reativar' para reativar o monitoramento."})
        lRet := .F.
    EndIf

Return lRet

/*/{Protheus.doc} MLTudOk
Pós-validação do modelo (TudoOk): impede duplicidade de Liga+Bitola ativa
/*/
Static Function MLTudOk(oModel)
    Local lRet    := .T.
    Local nOper   := oModel:GetOperation()
    Local oMaster := oModel:GetModel("ZA1MASTER")
    Local cNum    := oMaster:GetValue("ZA1_NUM")
    Local cLiga   := oMaster:GetValue("ZA1_LIGA")
    Local cBitola := oMaster:GetValue("ZA1_BITOLA")
    Local dVigenc := oMaster:GetValue("ZA1_VIGENC")

    If nOper == MODEL_OPERATION_INSERT .Or. nOper == MODEL_OPERATION_UPDATE
        If MLExiste(cLiga, cBitola, cNum)
            Help(" ", 1, "MLMONLIG", , "Já existe um monitoramento ATIVO para a Liga " + AllTrim(cLiga) + ;
                 " / Bitola " + AllTrim(cBitola) + ".", 1, 0)
            lRet := .F.
        ElseIf dVigenc <= dDataBase
            // Vigência no passado ou hoje: o job suspenderia o monitoramento na próxima execução
            Help(" ", 1, "MLMONLIG", , "A Data de Vigência deve ser maior que a data base (" + DToC(dDataBase) + ").", 1, 0)
            lRet := .F.
        EndIf
    EndIf

Return lRet

/*/{Protheus.doc} MLExiste
Verifica se já existe monitoramento ativo para a Liga+Bitola (exceto o próprio número)
/*/
Static Function MLExiste(cLiga, cBitola, cNum)
    Local lExiste  := .F.
    Local aAreaZA1 := ZA1->(GetArea())

    ZA1->(DbSetOrder(2)) // ZA1_FILIAL+ZA1_LIGA+ZA1_BITOLA
    If ZA1->(DbSeek(xFilial("ZA1") + PadR(cLiga, TamSX3("ZA1_LIGA")[1]) + PadR(cBitola, TamSX3("ZA1_BITOLA")[1])))
        While !ZA1->(Eof()) .And. ZA1->(ZA1_FILIAL + ZA1_LIGA + ZA1_BITOLA) == ;
              xFilial("ZA1") + PadR(cLiga, TamSX3("ZA1_LIGA")[1]) + PadR(cBitola, TamSX3("ZA1_BITOLA")[1])
            If ZA1->ZA1_NUM <> cNum .And. ZA1->ZA1_STATUS == "1"
                lExiste := .T.
                Exit
            EndIf
            ZA1->(DbSkip())
        EndDo
    EndIf

    RestArea(aAreaZA1)
Return lExiste

/*/{Protheus.doc} MLLIGSUS
Suspende (vermelho) ou reativa (verde) o monitoramento posicionado.
Ao reativar, pede uma nova Data de Vigência.
/*/
User Function MLLIGSUS()
    Local cDescr  := ""
    Local aPergs  := {}
    Local aRet    := {}
    Local dNovaVg := CToD("")

    // Browse vazio: não há registro posicionado
    If ZA1->(Eof()) .Or. Empty(ZA1->ZA1_NUM)
        MsgStop("Nenhum monitoramento selecionado.", "Monitoramento de Ligas")
        Return Nil
    EndIf

    cDescr := "Liga " + AllTrim(ZA1->ZA1_LIGA) + " / Bitola " + AllTrim(ZA1->ZA1_BITOLA)

    If ZA1->ZA1_STATUS == "1"
        // ---------- SUSPENDER ----------
        If MsgYesNo("Deseja suspender o monitoramento " + ZA1->ZA1_NUM + " (" + cDescr + ")?", "Monitoramento de Ligas")
            If RecLock("ZA1", .F.)
                ZA1->ZA1_STATUS := "2"
                ZA1->(MsUnlock())
                MsgInfo("Monitoramento suspenso com sucesso.", "Monitoramento de Ligas")
            EndIf
        EndIf

    Else
        // ---------- REATIVAR ----------
        If MLExiste(ZA1->ZA1_LIGA, ZA1->ZA1_BITOLA, ZA1->ZA1_NUM)
            MsgStop("Não é possível reativar: já existe outro monitoramento ATIVO para " + cDescr + ".", "Monitoramento de Ligas")
            Return Nil
        EndIf

        // Pede a nova Data de Vigência (sugere data base + 7 dias)
        aAdd(aPergs, {1, "Nova Data de Vigência", dDataBase + 7, "", "", "", "", 50, .T.})

        While .T.
            aRet := {}
            If !ParamBox(aPergs, "Reativar monitoramento " + ZA1->ZA1_NUM + " - " + cDescr, @aRet)
                Return Nil // usuário cancelou
            EndIf

            dNovaVg := aRet[1]

            If dNovaVg <= dDataBase
                MsgStop("A Data de Vigência deve ser maior que a data base (" + DToC(dDataBase) + ").", "Monitoramento de Ligas")
                aPergs[1][3] := dNovaVg // mantém o valor digitado na próxima tentativa
                Loop
            EndIf

            Exit
        EndDo

        If RecLock("ZA1", .F.)
            ZA1->ZA1_STATUS := "1"
            ZA1->ZA1_VIGENC := dNovaVg
            ZA1->(MsUnlock())
            MsgInfo("Monitoramento reativado com vigência até " + DToC(dNovaVg) + ".", "Monitoramento de Ligas")
        EndIf
    EndIf

Return Nil

/*/{Protheus.doc} MLLIGLEG
Exibe a legenda do browse
/*/
User Function MLLIGLEG()
    Local aLegenda := {}

    aAdd(aLegenda, {"BR_VERDE"   , "Monitoramento Ativo"   })
    aAdd(aLegenda, {"BR_VERMELHO", "Monitoramento Suspenso"})

    BrwLegenda("Monitoramento de Ligas", "Legenda", aLegenda)
Return Nil
