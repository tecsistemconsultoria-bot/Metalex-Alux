#Include 'Protheus.ch'
#Include 'Parmtype.ch'
#Include 'FwBrowse.ch'
#Include 'topconn.ch'
/***********************************************************************
Autor: Vinicius N. de Oliveira
Data: 16/04/2026
Consultoria: FIXSYSTEM
Uso: Atualizações
Tipo: Tela
Função: MTLFAT002
Info: Tela para rastreamento de fusão
************************************************************************/
User Function MLFAT02()

    Local cTitle  := "Rastreamento de Fusão"
    Local _aCoord := {050,000,900,1500} 

    Private cFusao      := Space(10)
    Private cLoteExp    := ""
    Private cOPFusao    := ""
    Private oFusao      := Nil
    Private oButton     := Nil
    Private oDlg        := Nil
    Private oPanel      := Nil
    Private oPanel1     := Nil
    Private oFWLayer    := Nil
    Private oBrwFusao   := Nil
    Private oBrwSerra   := Nil
    Private oBrwFHO     := Nil
    Private oBrwExpd    := Nil
    Private oBrwRejeic  := Nil
    Private oBrwComp    := Nil
    Private oBrwEmissao := Nil

    Private aFusao      := {}
    Private aSerra      := {}
    Private aFHO        := {}
    Private aExpedicao  := {}
    Private aRejeicao   := {}
    Private aComposicao := {}
    Private aEmissao    := {}
    Private aOPsFusao   := {}
    Private aLoteExp    := {} 

    Private oWinFusao   := Nil
    Private oWinSerra   := Nil
    Private oWinFHO     := Nil
    Private oWinExpd    := Nil
    Private oWinRejeic  := Nil
    Private oWinComp    := Nil
    Private oWinEmissao := Nil

    // Dialog principal
    Define MSDialog oDlg Title cTitle From _aCoord[1],_aCoord[2] To _aCoord[3],_aCoord[4] Pixel

    // Painel superior: campo Fusão + botão Verificar
    oPanel := TPanel():New(000,000,,oDlg,,,,,,100,045)
    oPanel:Align := CONTROL_ALIGN_TOP 

    oFusao := TGet():New(008,080,{|u|IIf(PCount() == 0,cFusao,cFusao := u)},oPanel,200,011,"",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cFusao",,,,,,,"Fusão: ",1)

    oButton := TButton():New(012,280,"Verificar",oPanel,{|| FWMsgRun(,{|| xCarregarDados()},'Aguarde','Buscando informações...')},055,018,,,.F.,.T.,.F.,,.F.,,,.F.)

    // Painel de conteúdo 
    oPanel1 := TPanel():New(000,000,,oDlg,,,,,,100,050)
    oPanel1:Align := CONTROL_ALIGN_ALLCLIENT

    oFWLayer := FWLayer():New()
    oFWLayer:Init(oPanel1,.F.)

    oFWLayer:AddCollumn("ColLeft",  080,.T.)
    oFWLayer:AddCollumn("ColRight", 020,.T.)

    oFWLayer:AddWindow("ColLeft","WinFusao",  "Fusão",       018,.F.,.F.)
    oFWLayer:AddWindow("ColLeft","WinSerra",  "Serra",       022,.F.,.F.)
    oFWLayer:AddWindow("ColLeft","WinFHO",    "FHO",         024,.F.,.F.)
    oFWLayer:AddWindow("ColLeft","WinExpd",   "Expedição",   018,.F.,.F.)
    oFWLayer:AddWindow("ColLeft","WinRejeic", "Rejeição",    018,.F.,.F.)

    oFWLayer:AddWindow("ColRight","WinComp",   "Composição Química", 050,.F.,.F.)
    oFWLayer:AddWindow("ColRight","WinEmissao","Emissão/NF",         050,.F.,.F.)

    oWinFusao   := oFWLayer:GetWinPanel("ColLeft",  "WinFusao" )
    oWinSerra   := oFWLayer:GetWinPanel("ColLeft",  "WinSerra" )
    oWinFHO     := oFWLayer:GetWinPanel("ColLeft",  "WinFHO"   )
    oWinExpd    := oFWLayer:GetWinPanel("ColLeft",  "WinExpd"  )
    oWinRejeic  := oFWLayer:GetWinPanel("ColLeft",  "WinRejeic")
    oWinComp    := oFWLayer:GetWinPanel("ColRight", "WinComp"  )
    oWinEmissao := oFWLayer:GetWinPanel("ColRight", "WinEmissao")

    //==================================================================
    // GRID 1 - FUSÃO
    //==================================================================
    oBrwFusao := FWBrowse():New()
    oBrwFusao:SetDataArray()
    oBrwFusao:SetArray(aFusao)
    oBrwFusao:DisableConfig()
    oBrwFusao:DisableReport()
    oBrwFusao:SetOwner(oWinFusao)

    xAddColFusao("FUSÃO",        {||aFusao[oBrwFusao:At(),01]}, "C",  6 )
    xAddColFusao("PRODUTO",      {||aFusao[oBrwFusao:At(),02]}, "C", 10 )
    xAddColFusao("DESCRIÇÃO",    {||aFusao[oBrwFusao:At(),03]}, "C", 20 )
    xAddColFusao("DIÂMETRO",     {||cValToChar(aFusao[oBrwFusao:At(),04])}, "C",  6 )
    xAddColFusao("COMPRIMENTO",  {||cValToChar(aFusao[oBrwFusao:At(),05])}, "C",  8 )
    xAddColFusao("QT PROD",      {||cValToChar(aFusao[oBrwFusao:At(),06])}, "C",  6 )
    xAddColFusao("QT ACABADO",   {||cValToChar(aFusao[oBrwFusao:At(),07])}, "C",  7 )
    xAddColFusao("POÇO",         {||cValToChar(aFusao[oBrwFusao:At(),08])}, "C",  5 )
    xAddColFusao("INI VAZ",      {||aFusao[oBrwFusao:At(),09]}, "C", 14 )
    xAddColFusao("FIM VAZ",      {||aFusao[oBrwFusao:At(),10]}, "C", 14 )

    //==================================================================
    // GRID 2 - SERRA
    //==================================================================
    oBrwSerra := FWBrowse():New()
    oBrwSerra:SetDataArray()
    oBrwSerra:SetArray(aSerra)
    oBrwSerra:DisableConfig()
    oBrwSerra:DisableReport()
    oBrwSerra:SetOwner(oWinSerra)

    xAddColSerra("FUSÃO",        {||aSerra[oBrwSerra:At(),01]}, "C",  6 )
    xAddColSerra("RECURSO",      {||aSerra[oBrwSerra:At(),09]}, "C", 10 )
    xAddColSerra("PRODUTO",      {||aSerra[oBrwSerra:At(),02]}, "C", 10 )
    xAddColSerra("DESCRIÇÃO",    {||aSerra[oBrwSerra:At(),03]}, "C", 20 )
    xAddColSerra("TP PRODUCAO",  {||aSerra[oBrwSerra:At(),04]}, "C",  8 )
    xAddColSerra("COMPRIMENTO",  {||cValToChar(aSerra[oBrwSerra:At(),05])}, "C",  8 )
    xAddColSerra("QTE",          {||cValToChar(aSerra[oBrwSerra:At(),06])}, "C",  6 )
    xAddColSerra("PECAS",        {||cValToChar(aSerra[oBrwSerra:At(),07])}, "C",  6 )
    xAddColSerra("DT_SERRA",     {||aSerra[oBrwSerra:At(),08]}, "C", 10 )

    //==================================================================
    // GRID 3 - FHO
    //==================================================================
    oBrwFHO := FWBrowse():New()
    oBrwFHO:SetDataArray()
    oBrwFHO:SetArray(aFHO)
    oBrwFHO:DisableConfig()
    oBrwFHO:DisableReport()
    oBrwFHO:SetOwner(oWinFHO)

    xAddColFHO("NR_CONTROLE",   {||aFHO[oBrwFHO:At(),01]}, "C",  8 )
    xAddColFHO("FUSÃO",         {||aFHO[oBrwFHO:At(),02]}, "C",  6 )
    xAddColFHO("TURNO",         {||aFHO[oBrwFHO:At(),03]}, "C",  8 )
    xAddColFHO("FORNO",         {||aFHO[oBrwFHO:At(),04]}, "C",  6 )
    xAddColFHO("DT_FHO",        {||aFHO[oBrwFHO:At(),05]}, "C", 10 )
    xAddColFHO("CD_CAMADA",     {||cValToChar(aFHO[oBrwFHO:At(),06])}, "C",  6 )
    xAddColFHO("CD_PRODUTO",    {||cValToChar(aFHO[oBrwFHO:At(),07])}, "C",  8 )
    xAddColFHO("QTDE",          {||cValToChar(aFHO[oBrwFHO:At(),08])}, "C",  5 )
    xAddColFHO("PECAS",         {||cValToChar(aFHO[oBrwFHO:At(),09])}, "C",  5 )
    xAddColFHO("QT_COMPRIMENTO",{||cValToChar(aFHO[oBrwFHO:At(),10])}, "C",  8 )

    //==================================================================
    // GRID 4 - EXPEDIÇÃO
    //==================================================================
    oBrwExpd := FWBrowse():New()
    oBrwExpd:SetDataArray()
    oBrwExpd:SetArray(aExpedicao)
    oBrwExpd:DisableConfig()
    oBrwExpd:DisableReport()
    oBrwExpd:SetOwner(oWinExpd)

    xAddColExpd("EMBALAGEM",  {||aExpedicao[oBrwExpd:At(),01]}, "C",  6 )
    xAddColExpd("PRODUTO",    {||aExpedicao[oBrwExpd:At(),02]}, "C", 10 )
    xAddColExpd("DESCRIÇÃO",  {||aExpedicao[oBrwExpd:At(),03]}, "C", 20 )
    xAddColExpd("QTDE ETIQ",  {||cValToChar(aExpedicao[oBrwExpd:At(),04])}, "C",  6 )
    xAddColExpd("QT PEÇAS",   {||cValToChar(aExpedicao[oBrwExpd:At(),05])}, "C",  6 )
    xAddColExpd("EXPEDIDO",   {||aExpedicao[oBrwExpd:At(),06]}, "C",  3 )

    //==================================================================
    // GRID 5 - REJEIÇÃO
    //==================================================================
    oBrwRejeic := FWBrowse():New()
    oBrwRejeic:SetDataArray()
    oBrwRejeic:SetArray(aRejeicao)
    oBrwRejeic:DisableConfig()
    oBrwRejeic:DisableReport()
    oBrwRejeic:SetOwner(oWinRejeic)

    xAddColRejeic("FUSÃO",       {||aRejeicao[oBrwRejeic:At(),01]}, "C",  6 )
    xAddColRejeic("PRODUTO",     {||aRejeicao[oBrwRejeic:At(),02]}, "C", 10 )
    xAddColRejeic("DESCRIÇÃO",   {||aRejeicao[oBrwRejeic:At(),03]}, "C", 20 )
    xAddColRejeic("REJEITO",     {||aRejeicao[oBrwRejeic:At(),04]}, "C",  6 )
    xAddColRejeic("DESCRIÇÃO",   {||aRejeicao[oBrwRejeic:At(),05]}, "C", 20 )
    xAddColRejeic("QT PEÇA",     {||cValToChar(aRejeicao[oBrwRejeic:At(),06])}, "C",  6 )
    xAddColRejeic("SETOR",       {||aRejeicao[oBrwRejeic:At(),07]}, "C",  8 )

    //==================================================================
    // GRID 6 - COMPOSIÇÃO QUÍMICA
    //==================================================================
    oBrwComp := FWBrowse():New()
    oBrwComp:SetDataArray()
    oBrwComp:SetArray(aComposicao)
    oBrwComp:DisableConfig()
    oBrwComp:DisableReport()
    oBrwComp:SetOwner(oWinComp)

    xAddColComp("ELEMENTO",  {||aComposicao[oBrwComp:At(),01]}, "C",  6 )
    xAddColComp("PE EL",     {||cValToChar(aComposicao[oBrwComp:At(),02])}, "C",  8 )
    xAddColComp("MIN",       {||cValToChar(aComposicao[oBrwComp:At(),03])}, "C",  6 )
    xAddColComp("MAX",       {||cValToChar(aComposicao[oBrwComp:At(),04])}, "C",  6 )

    oBrwComp:SetBlkBackColor({|| fCorLinha(aComposicao[oBrwComp:At(),02],aComposicao[oBrwComp:At(),03],aComposicao[oBrwComp:At(),04]) })
    oBrwComp:SetBlkColor({|| fCorTexto(aComposicao[oBrwComp:At(),02],aComposicao[oBrwComp:At(),03],aComposicao[oBrwComp:At(),04]) })

    //==================================================================
    // GRID 7 - EMISSÃO / NF
    //==================================================================
    oBrwEmissao := FWBrowse():New()
    oBrwEmissao:SetDataArray()
    oBrwEmissao:SetArray(aEmissao)
    oBrwEmissao:DisableConfig()
    oBrwEmissao:DisableReport()
    oBrwEmissao:SetOwner(oWinEmissao)

    xAddColEmissao("EMISSÃO",  {||aEmissao[oBrwEmissao:At(),01]}, "C", 10 )
    xAddColEmissao("NR NF",    {||aEmissao[oBrwEmissao:At(),02]}, "C",  8 )
    xAddColEmissao("CLIENTE",  {||aEmissao[oBrwEmissao:At(),03]}, "C", 20 )

    //------------------------------------------------------------------
    // Ativar os browses
    //------------------------------------------------------------------
    oBrwFusao:Activate()
    oBrwSerra:Activate()
    oBrwFHO:Activate()
    oBrwExpd:Activate()
    oBrwRejeic:Activate()
    oBrwComp:Activate()
    oBrwEmissao:Activate()

    // Ativar a dialog
    oDlg:Activate(,,,.T.)

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 13/05/2026
Consultoria: FixSystem
Uso: Metalex
Info: Cor da Linha
*==================================================================*/
Static Function fCorLinha(nReal,nMin,nMax)

    Local nCorLinha := RGB(255,255,255)

	If nReal < nMin .Or. nReal > nMax
		nCorLinha := RGB(255,44,44)
	Endif 

Return(nCorLinha)

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 13/05/2026
Consultoria: FixSystem
Uso: Metalex
Info: Cor do Texto
*==================================================================*/
Static Function fCorTexto(nReal,nMin,nMax)

    Local nCorTexto := CLR_BLACK

    If nReal < nMin .Or. nReal > nMax
		nCorTexto := CLR_WHITE
	Endif 

Return(nCorTexto)

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Função auxiliar para adicionar colunas
*==================================================================*/
Static Function xAddColFusao(cTit, bData, cTipo, nTam)

    Local oCol := FWBrwColumn():New()

    oCol:SetData(bData)
    oCol:SetTitle(cTit)
    oCol:SetType(cTipo)
    oCol:SetSize(nTam)

    If cTipo == "N"
        oCol:SetDecimal(2)
    Endif 

    oBrwFusao:SetColumns({oCol})

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Função auxiliar para adicionar colunas
*==================================================================*/
Static Function xAddColSerra(cTit, bData, cTipo, nTam)

    Local oCol := FWBrwColumn():New()

    oCol:SetData(bData)
    oCol:SetTitle(cTit)
    oCol:SetType(cTipo)
    oCol:SetSize(nTam)

    If cTipo == "N"
        oCol:SetDecimal(2)
    Endif 

    oBrwSerra:SetColumns({oCol})

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Função auxiliar para adicionar colunas
*==================================================================*/
Static Function xAddColFHO(cTit, bData, cTipo, nTam)

    Local oCol := FWBrwColumn():New()

    oCol:SetData(bData)
    oCol:SetTitle(cTit)
    oCol:SetType(cTipo)
    oCol:SetSize(nTam)

    If cTipo == "N"
        oCol:SetDecimal(2)
    Endif 

    oBrwFHO:SetColumns({oCol})

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Função auxiliar para adicionar colunas
*==================================================================*/
Static Function xAddColExpd(cTit, bData, cTipo, nTam)

    Local oCol := FWBrwColumn():New()

    oCol:SetData(bData)
    oCol:SetTitle(cTit)
    oCol:SetType(cTipo)
    oCol:SetSize(nTam)

    If cTipo == "N"
        oCol:SetDecimal(2)
    Endif 

    oBrwExpd:SetColumns({oCol})

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Função auxiliar para adicionar colunas
*==================================================================*/
Static Function xAddColRejeic(cTit, bData, cTipo, nTam)

    Local oCol := FWBrwColumn():New()

    oCol:SetData(bData)
    oCol:SetTitle(cTit)
    oCol:SetType(cTipo)
    oCol:SetSize(nTam)

    If cTipo == "N"
        oCol:SetDecimal(2)
    Endif 

    oBrwRejeic:SetColumns({oCol})

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Função auxiliar para adicionar colunas
*==================================================================*/
Static Function xAddColComp(cTit, bData, cTipo, nTam)

    Local oCol := FWBrwColumn():New()

    oCol:SetData(bData)
    oCol:SetTitle(cTit)
    oCol:SetType(cTipo)
    oCol:SetSize(nTam)

    If cTipo == "N"
        oCol:SetDecimal(2)
    Endif

    oBrwComp:SetColumns({oCol})

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Função auxiliar para adicionar colunas
*==================================================================*/
Static Function xAddColEmissao(cTit, bData, cTipo, nTam)

    Local oCol := FWBrwColumn():New()

    oCol:SetData(bData)
    oCol:SetTitle(cTit)
    oCol:SetType(cTipo)
    oCol:SetSize(nTam)

    If cTipo == "N"
        oCol:SetDecimal(2)
    Endif 

    oBrwEmissao:SetColumns({oCol})

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Carrega dados
*==================================================================*/
Static Function xCarregarDados()

    Local cFus  := AllTrim(cFusao)
    Local lRet  := .T.
    Local nX    := 1

    If Empty(cFus)
        MsgAlert("Informe o código da Fusão!","Atenção")
        lRet := .F.
    Endif

    If lRet

        For nX := 1 To 2

            //Limpa arrays
            aFusao      := {}
            aSerra      := {}
            aFHO        := {}
            aExpedicao  := {}
            aRejeicao   := {}
            aComposicao := {}
            aEmissao    := {}
            aOPsFusao   := {}
            aLoteExp    := {}

            xCarregaFusao(cFus)
            xCarregaSerra(cFus)
            xCarregaFHO(cFus)
            xCarregaComposicao(cFus)
            xCarregaEmissao(cFus)
            xCarregaExpedicao(cFus,IIf(Len(aEmissao) > 0,"SIM","NÃO"))
            xCarregaRejeicao(cFus)

            // Atualiza todos os browses
            oBrwFusao:SetArray(aFusao)
            oBrwFusao:Refresh()

            oBrwSerra:SetArray(aSerra)
            oBrwSerra:Refresh()

            oBrwFHO:SetArray(aFHO)
            oBrwFHO:Refresh()

            oBrwExpd:SetArray(aExpedicao)
            oBrwExpd:Refresh()

            oBrwRejeic:SetArray(aRejeicao)
            oBrwRejeic:Refresh()

            oBrwComp:SetArray(aComposicao)
            oBrwComp:Refresh()

            oBrwEmissao:SetArray(aEmissao)
            oBrwEmissao:Refresh()

        Next nX 

    Endif 

Return

/*=================================================================
Autor: Vinicius N. de Oliveira
Data: 23/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Carrega dados da Fusão via V_MOVIMENTOS + JOIN SB1
ROTINA = RPCP001
Campos: FUSÃO | PRODUTO | DESCRIÇÃO | DIÂMETRO | COMPRIMENTO | QT PROD 
| QT ACABADO | POÇO | INI VAZ
*==================================================================*/
Static Function xCarregaFusao(cFus)

    Local cQuery    := ""
    Local cAliasTRB := GetNextAlias()

    cQuery := " SELECT "
    cQuery += "   VM.LOTE        AS FUSAO,        "
    cQuery += "   VM.OP          AS OP_NUM,       "
    cQuery += "   VM.PRODUTO     AS PRODUTO,      "
    cQuery += "   VM.DESCRIC     AS DESCRICAO,    "
    cQuery += "   SB1.B1_PESO    AS DIAMETRO,     "  
    cQuery += "   SB1.B1_XCOMPRI AS COMPRIMENTO,  "  
    cQuery += "   VM.QUANTIDADE  AS QTPROD,       "
    cQuery += "   VM.QTSEGUM     AS QTACAB,       "  
    cQuery += "   SC2.C2_XPOCO   AS POCO,         " 
    cQuery += "   SC2.C2_XDINREA AS INIVAZ,       "
    cQuery += "   SC2.C2_XHINREA AS HINIVAZ,      "
    cQuery += "   SC2.C2_XDFIREA AS FIMVAZ,       "
    cQuery += "   SC2.C2_XHFIREA AS HFIMVAZ       "
    cQuery += " FROM V_MOVIMENTOS VM "
    cQuery += " INNER JOIN "+ RetSQLName("SB1") + " SB1 "
    cQuery += "   ON  SB1.B1_COD    = VM.PRODUTO "
    cQuery += "   AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
    cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
    cQuery += " INNER JOIN "+ RetSQLName("SC2") + " SC2 "
    cQuery += "   ON SC2.C2_FILIAL = VM.FILIAL"
    cQuery += "   AND SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN = VM.OP"
    cQuery += "   AND SC2.D_E_L_E_T_ = ''"
    cQuery += " WHERE VM.ROTINA = 'RPCP001' "
    cQuery += " AND VM.ES = 'E'"
    cQuery += " AND VM.LOTE LIKE '%" + cFus + "%' "
    cQuery += " AND VM.LOCAL = '22'"
	
    cQuery    := ChangeQuery(cQuery)
    cAliasTRB := MPSysOpenQuery(cQuery)

    While !(cAliasTRB)->(EoF())

        // [01] FUSÃO | [02] PRODUTO | [03] DESCRIÇÃO | [04] DIÂMETRO | [05] COMPRIMENTO
        // [06] QT PROD | [07] QT ACABADO | [08] POÇO | [09] INI VAZ
        aAdd(aFusao, { AllTrim((cAliasTRB)->FUSAO),    ;
                       AllTrim((cAliasTRB)->PRODUTO),   ;
                       AllTrim((cAliasTRB)->DESCRICAO), ;
                       (cAliasTRB)->DIAMETRO,           ;
                       (cAliasTRB)->COMPRIMENTO,        ;
                       Round((cAliasTRB)->QTPROD,2),    ;
                       Round((cAliasTRB)->QTACAB,2),    ;
                       (cAliasTRB)->POCO,               ;
                       AllToChar(SToD((cAliasTRB)->INIVAZ)) +" - " + AllTrim((cAliasTRB)->HINIVAZ),;
                       AllToChar(SToD((cAliasTRB)->FIMVAZ)) +" - " + AllTrim((cAliasTRB)->HFIMVAZ)})

        cOPFusao   := (cAliasTRB)->OP_NUM

        If aScan(aOPsFusao, AllTrim((cAliasTRB)->OP_NUM)) == 0
            aAdd(aOPsFusao, AllTrim((cAliasTRB)->OP_NUM))
        EndIf

        (cAliasTRB)->(DbSkip())


    EndDo

    (cAliasTRB)->(DbCloseArea())

Return

/*=================================================================
Autor: Vinicius N. de Oliveira
Data: 23/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Carrega dados da Serra via V_MOVIMENTOS + JOIN SB1
ROTINA = TELASERRA
Campos: FUSÃO | PRODUTO | DESCRIÇÃO | TP PRODUCAO | COMPRIMENTO 
| QTE | DT_SERRA
*==================================================================*/
Static Function xCarregaSerra(cFus)

    Local cQuery    := ""
    Local cAliasTRB := GetNextAlias()

    cQuery := " SELECT "
    cQuery += "   VM.LOTE        AS FUSAO,        "
    cQuery += "   VM.OP          AS OP_NUM,       "
    cQuery += "   VM.PRODUTO     AS PRODUTO,      "
    cQuery += "   VM.DESCRIC     AS DESCRICAO,    "
    cQuery += "   VM.TIPO        AS TPPROD,       " 
    cQuery += "   SB1.B1_XCOMPRI AS COMPRIMENTO,  "
    cQuery += "   VM.QUANTIDADE  AS QTE,          "
    cQuery += "   VM.QTSEGUM     AS PECAS,        "
    cQuery += "   VM.DT_EMISSAO  AS DTSERRA,      "
    cQuery += " (SELECT TOP 1 SH6.H6_RECURSO " 
    cQuery += " FROM "+RetSQLName("SH6")+" SH6" 
    cQuery += " WHERE SH6.H6_OP = VM.OP "
    cQuery += " AND SH6.D_E_L_E_T_ <> '*') AS RECURSO "
    cQuery += " FROM V_MOVIMENTOS VM "
    cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
    cQuery += "   ON  SB1.B1_COD    = VM.PRODUTO "
    cQuery += "   AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
    cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
    cQuery += " WHERE VM.ROTINA = 'TELASERRA' "
    cQuery += " AND VM.LOCAL = '24'"
    cQuery += " AND VM.ES = 'E'"
    cQuery += " AND VM.LOTE LIKE '%" + cFus + "%' "

	cQuery    := ChangeQuery(cQuery)
    cAliasTRB := MPSysOpenQuery(cQuery)

    While !(cAliasTRB)->(EoF())

        // [01] FUSÃO | [02] PRODUTO | [03] DESCRIÇÃO | [04] TP PRODUCAO | [05] COMPRIMENTO
        // [06] QTE | [07] DT_SERRA
        aAdd(aSerra, { AllTrim((cAliasTRB)->FUSAO),     ;
                       AllTrim((cAliasTRB)->PRODUTO),   ;
                       AllTrim((cAliasTRB)->DESCRICAO), ;
                       AllTrim((cAliasTRB)->TPPROD),    ;
                       (cAliasTRB)->COMPRIMENTO,        ;
                       Round((cAliasTRB)->QTE,2),       ;
                       Round((cAliasTRB)->PECAS,0),     ;
                       DToC((cAliasTRB)->DTSERRA),      ;
                       (cAliasTRB)->RECURSO})


        If aScan(aOPsFusao, AllTrim((cAliasTRB)->OP_NUM)) == 0
            aAdd(aOPsFusao, AllTrim((cAliasTRB)->OP_NUM))
        EndIf

        (cAliasTRB)->(DbSkip())

    EndDo

    (cAliasTRB)->(DbCloseArea())

    //---------------------------------------
    // Regra de fusão levantada com o Danilo
    //---------------------------------------
    cQuery    := ""
    cAliasTRB := GetNextAlias()

    cQuery := " SELECT"
    cQuery += "   OP AS OP_NUM"
    cQuery += " FROM V_MOVIMENTOS"
    cQuery += " WHERE ROTINA = 'TELASERRA'"
    cQuery += " AND LOCAL = '22'"
    cQuery += " AND ES = 'S'"
    cQuery += " AND LOTE LIKE '%" + cFus + "%'"

	cQuery    := ChangeQuery(cQuery)
    cAliasTRB := MPSysOpenQuery(cQuery)

    While !(cAliasTRB)->(EoF())

        If aScan(aOPsFusao, AllTrim((cAliasTRB)->OP_NUM)) == 0
            aAdd(aOPsFusao, AllTrim((cAliasTRB)->OP_NUM))
        EndIf

        (cAliasTRB)->(DbSkip())

    EndDo

    (cAliasTRB)->(DbCloseArea())

Return

/*=================================================================
Autor: Vinicius N. de Oliveira
Data: 23/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Carrega dados do FHO via V_MOVIMENTOS + JOIN SZC (forno) + SZD (camada) + SB1 (comprimento)
ROTINA = BROWSEFHO
DOCUMENTO da view = ZC_COD (chave para SZC)
Campos: NR_CONTROLE | FUSÃO | TURNO | FORNO | DT_FHO | CD_CAMADA 
| CD_PRODUTO | QTDE | QT_COMPRIMENTO
*==================================================================*/
Static Function xCarregaFHO(cFus)

    Local cQuery    := ""
    Local cAliasTRB := GetNextAlias()

    cQuery := " SELECT "
    cQuery += "   SZC.ZC_COD     AS NRCTRL,       "  // NR_CONTROLE = DOCUMENTO da view (= ZC_COD)
    cQuery += "   VM.OP          AS OP_NUM,       "
    cQuery += "   VM.LOTE        AS FUSAO,        "
    cQuery += "   ' '            AS TURNO,        "  // TURNO: sem fonte definida
    cQuery += "   SZC.ZC_FORNO   AS FORNO,        "  // Forno vem de SZC via JOIN por DOCUMENTO
    cQuery += "   VM.DT_EMISSAO  AS DTFHO,        "
    cQuery += "   SZD.ZD_CAMADA  AS CAMADA,       "  // Camada vem de SZD via JOIN por ZC_COD
    cQuery += "   VM.PRODUTO     AS PRODUTO,      "
    cQuery += "   VM.QUANTIDADE  AS QTE,          "
    cQuery += "   VM.QTSEGUM    AS PECAS,         "
    cQuery += "   SB1.B1_XCOMPRI AS COMPRIMENTO   "  // Comprimento vem de B1_XCOMPRI (SB1)
    cQuery += " FROM V_MOVIMENTOS VM "
    cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
    cQuery += "   ON  SB1.B1_COD     = VM.produto "
    cQuery += "   AND SB1.B1_FILIAL  = '" + xFilial("SB1") + "' "
    cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
    cQuery += " INNER JOIN " + RetSqlName("SZD") + " SZD"
    cQuery += " 	ON ZD_FILIAL = VM.FILIAL"
    cQuery += " 	AND ZD_OP = VM.op"
    cQuery += " 	AND ZD_PROD = VM.produto"
    cQuery += " 	AND SZD.D_E_L_E_T_ = ''"
    cQuery += " INNER JOIN " + RetSqlName("SZC") + " SZC" 
    cQuery += " 	ON ZC_FILIAL = SZD.ZD_FILIAL"
    cQuery += " 	AND ZC_COD = SZD.ZD_COD"	
    cQuery += " 	AND SZC.D_E_L_E_T_ = ''"
    cQuery += " WHERE VM.ROTINA = 'BROWSEFHO' "
    cQuery += " AND VM.LOCAL = '49'"
    cQuery += " AND VM.ES = 'E'"
    cQuery += " AND VM.LOTE LIKE '%" + cFus + "%' "
    cQuery += " AND ZD_LOTECTL LIKE '%" + cFus + "%' "

	cQuery    := ChangeQuery(cQuery)
    cAliasTRB := MPSysOpenQuery(cQuery)

    While !(cAliasTRB)->(EoF())

        // [01] NR_CONTROLE | [02] FUSÃO | [03] TURNO | [04] FORNO | [05] DT_FHO
        // [06] CD_CAMADA | [07] CD_PRODUTO | [08] QTDE | [09] QT_COMPRIMENTO
        aAdd(aFHO, { AllTrim((cAliasTRB)->NRCTRL),    ;
                     AllTrim((cAliasTRB)->FUSAO),     ;
                     AllTrim((cAliasTRB)->TURNO),     ;
                     AllTrim((cAliasTRB)->FORNO),     ;
                     DToC((cAliasTRB)->DTFHO),        ;
                     (cAliasTRB)->CAMADA,             ;
                     AllTrim((cAliasTRB)->PRODUTO),   ;
                     Round((cAliasTRB)->QTE,2),       ;
                     (cAliasTRB)->PECAS,              ;
                     (cAliasTRB)->COMPRIMENTO })

        If aScan(aOPsFusao, AllTrim((cAliasTRB)->OP_NUM)) == 0
            aAdd(aOPsFusao, AllTrim((cAliasTRB)->OP_NUM))
        EndIf
        
        (cAliasTRB)->(DbSkip())

    EndDo

    (cAliasTRB)->(DbCloseArea())

Return

/*=================================================================
Autor: Vinicius N. de Oliveira
Data: 28/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Carrega dados da Expedição via V_MOVIMENTOS + JOIN SB1
Filtros: Query 1 (Base Original) -> Query 2 (TELAEMBALAGEM + ES = 'E')
*==================================================================*/
Static Function xCarregaExpedicao(cFus,cExpOpc)

    Local cQuery    := ""
    Local cAliasTRB := GetNextAlias()
    Local cOPsIn    := ""
    Local aLocalOPs := {}
    Local nI        := 0

    cLoteExp := ""

    cQuery := " SELECT DISTINCT VM.OP AS OP_NUM "
    cQuery += " FROM V_MOVIMENTOS VM "
    cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
    cQuery += "   ON  SB1.B1_COD    = VM.produto "
    cQuery += "   AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
    cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
    cQuery += " WHERE VM.ROTINA = 'TELAEMBALAGEM' "
    cQuery += " AND VM.LOCAL_OP = '29' " 
    cQuery += " AND VM.ES = 'S' "
    cQuery += " AND VM.LOTE LIKE '%" + cFus + "%' "

    cQuery    := ChangeQuery(cQuery)
    cAliasTRB := MPSysOpenQuery(cQuery)

    While !(cAliasTRB)->(EoF())

        If !Empty((cAliasTRB)->OP_NUM)
            aAdd(aLocalOPs, AllTrim((cAliasTRB)->OP_NUM))
        EndIf

        (cAliasTRB)->(DbSkip())

    EndDo

    (cAliasTRB)->(DbCloseArea())

    If Len(aLocalOPs) == 0
        Return
    EndIf

    For nI := 1 To Len(aLocalOPs)
        cOPsIn += "'" + aLocalOPs[nI] + "'" + IIf(nI < Len(aLocalOPs), ",", "")
    Next nI

    // 2ª QUERY: Filtra TELAEMBALAGEM, ES = 'E' e as OPs encontradas
    cAliasTRB := GetNextAlias()

    cQuery := " SELECT "
    cQuery += "   VM.LOTE                        AS FUSAO,    "
    cQuery += "   VM.OP                          AS OP_NUM,   "
    cQuery += "   VM.PRODUTO                     AS PRODUTO,  "
    cQuery += "   VM.DESCRIC                     AS DESCRICAO,"
    cQuery += "   VM.QUANTIDADE                  AS QTE_ETIQ, "
    cQuery += "   VM.QTSEGUM                     AS QT_PECAS  "
    cQuery += " FROM V_MOVIMENTOS VM "
    cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
    cQuery += "   ON  SB1.B1_COD    = VM.PRODUTO "
    cQuery += "   AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
    cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
    cQuery += " WHERE VM.ROTINA = 'TELAEMBALAGEM' "
    cQuery += " AND VM.LOCAL = '29' " 
    cQuery += " AND VM.ES = 'E' "
    cQuery += " AND VM.OP IN (" + cOPsIn + ") "

    cQuery    := ChangeQuery(cQuery)
    cAliasTRB := MPSysOpenQuery(cQuery)

    While !(cAliasTRB)->(EoF())

        // Adiciona ao array da Grid
        aAdd(aExpedicao, { AllTrim((cAliasTRB)->FUSAO),    ;
                           AllTrim((cAliasTRB)->PRODUTO),   ;
                           AllTrim((cAliasTRB)->DESCRICAO), ;
                           Round((cAliasTRB)->QTE_ETIQ,2),  ;
                           (cAliasTRB)->QT_PECAS,           ;
                           cExpOpc })

        aAdd(aLoteExp,AllTrim((cAliasTRB)->FUSAO))

        (cAliasTRB)->(DbSkip())

    EndDo

    For nI := 1 To Len(aLoteExp)
        cLoteExp += "'" + aLoteExp[nI] + "'" + IIf(nI < Len(aLoteExp), ",", "")
    Next nI

    (cAliasTRB)->(DbCloseArea())

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Carrega dados da Composição Química
*==================================================================*/
Static Function xCarregaComposicao(cFus)

    Local cQuery    := ""
    Local cAliasTRB := GetNextAlias()
    Local cProdOP   := Posicione("SC2",1,xFilial("SC2")+cOPFusao,"C2_PRODUTO")
    Local cLigaASTM := Posicione("SB1",1,xFilial("SB1")+cProdOP,"B1_XGRLIGA")
    Local cVariante := Posicione("SB1",1,xFilial("SB1")+cProdOP,"B1_XVARIAN")

	cQry := "SELECT TOP 1 B1_COD,B1_DESC,B1_XGRLIGA,B1_XVARIAN,B8_LOTECTL,B8_QTDORI,B8_QTDORI,B8_SALDO,B8_LOCAL,B8_SALDO2,B8_EMPENHO,B8_DATA "
	cQry += "FROM SB8010 SB8 "
	cQry += "	INNER JOIN SB1010 SB1 ON SB1.D_E_L_E_T_='' AND B1_COD=B8_PRODUTO "
	cQry += "WHERE SB8.D_E_L_E_T_='' "
	cQry += "AND B8_LOTECTL LIKE '"+Alltrim(cFus)+"%' "
	cQry += "ORDER BY B8_DATA DESC,B8_LOCAL "
	TcQuery cQry New Alias "SB8X"
	TCSetField("SB8X","B8_DATA","D")
	DbSelectArea("SB8X")
    cLigaASTM 	:= SB8X->B1_XGRLIGA
    cVariante 	:= SB8X->B1_XVARIAN
    SB8X->(DbCloseArea())

    // Query: Tabela SZ8 (COMPOSIÇÃO QUÍMICA) utilizando a chave Z8_FUSAO
    cQuery := " SELECT DISTINCT Z8_ENSAIO AS ELEMENTO, Z8_REAL AS PE_EL, Z7_MIN AS VMIN, Z7_MAX AS VMAX "
    cQuery += " FROM " + RetSQLName("SZ8") + " SZ8 "
    cQuery += " LEFT JOIN  " + RetSQLName("SZ7") + " SZ7 " 
    cQuery += " ON  Z7_FILIAL = Z8_FILIAL"
    cQuery += " AND Z7_ENSAIO = Z8_ENSAIO"
    cQuery += " WHERE Z8_FILIAL = '" + xFilial("SZ8") + "' "
    cQuery += " AND Z8_FUSAO LIKE '%" + cFus + "%' "
    cQuery += " AND Z8_DTHR = (SELECT MAX(Z8_DTHR) ULTIMA FROM SZ8010 SZ8L WHERE SZ8L.Z8_FUSAO=SZ8.Z8_FUSAO AND SZ8L.Z8_AMOSTRA = '01' ) "
    cQuery += " AND Z8_AMOSTRA = '01'"
    cQuery += " AND Z7_GRLIGA = '"+cLigaASTM+"'" 
    cQuery += " AND Z7_VARIAN = '"+cVariante+"'"
    cQuery += " AND SZ8.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery(cQuery)

    /*If FWIsAdmin()
        MsgAlert("Composição")
        Showlog(cQuery)
    Endif*/ 

    cAliasTRB := MPSysOpenQuery(cQuery)

    While !(cAliasTRB)->(EoF())

        // Colunas: ELEMENTO | PE EL | MIN | MAX
        aAdd(aComposicao, { (cAliasTRB)->ELEMENTO,;
                            Round((cAliasTRB)->PE_EL,2),;
                            (cAliasTRB)->VMIN,;
                            (cAliasTRB)->VMAX })

        (cAliasTRB)->(DbSkip())

    EndDo

    (cAliasTRB)->(DbCloseArea())

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Carrega itens de rejeição (Local 33) baseado nas OPs
*==================================================================*/
Static Function xCarregaRejeicao(cFus)

    Local cQuery    := ""
    Local cAliasTRB := GetNextAlias()
    Local cOPsIn    := ""
    Local nI

    // Se nenhuma OP foi vinculada a essa fusão, encerra
    If Len(aOPsFusao) == 0
        Return
    EndIf

    // Prepara as OPs para a cláusula IN() do SQL
    For nI := 1 To Len(aOPsFusao)
        cOPsIn += "'" + aOPsFusao[nI] + "'" + IIf(nI < Len(aOPsFusao), ",", "")
    Next nI

    cQuery := " SELECT"
    cQuery += " PRODUTO AS PRODUTO,"
    cQuery += " DESCRIC AS DESCRICAO,"
    cQuery += " QTSEGUM AS QTE"
    cquery += " FROM V_MOVIMENTOS " 
    cQuery += " WHERE OP IN (" + cOPsIn + ")"
    cQuery += " AND PRODUTO IN ('4000442','4000005')"
    cQuery += " AND LOCAL = '33'"

    cQuery := ChangeQuery(cQuery)

    /*If FWIsAdmin()
        MsgAlert("Rejeição")
        Showlog(cQuery)
    Endif*/ 

    cAliasTRB := MPSysOpenQuery(cQuery)

    While !(cAliasTRB)->(EoF())

        // [01] FUSÃO | [02] PRODUTO | [03] DESCRIÇÃO | [04] REJEITO | [05] DESCRIÇÃO | [06] QT PEÇA | [07] SETOR
        aAdd(aRejeicao, { cFus, ;
                          (cAliasTRB)->PRODUTO, ;
                          (cAliasTRB)->DESCRICAO, ;
                          "", ; // REJEITO 
                          "", ; // DESCRIÇÃO DO MOTIVO
                          Round((cAliasTRB)->QTE,2), ;
                          "" })

        (cAliasTRB)->(DbSkip())

    EndDo

    (cAliasTRB)->(DbCloseArea())

Return

/*=================================================================
Autor: Vinicius .N de Oliveira
Data: 16/04/2026
Consultoria: FixSystem
Uso: Metalex
Info: Carrega dados da NF e Cliente
*==================================================================*/
Static Function xCarregaEmissao(cFus)

    Local cQuery     := ""
    Local cAliasLot  := GetNextAlias()
    Local cAliasDoc  := GetNextAlias()
    Local cAliasSD2  := GetNextAlias()
    Local cDocs      := ""
    Local cLoteDoc   := ""
    Local nI         := 0
    Local aDocExp    := {}

    If !Empty(cLoteExp)

        cQuery := " SELECT * FROM V_MOVIMENTOS"
        cQuery += " WHERE LOCAL = '29' "
        cQuery += " AND ES = 'S' " 
        cQuery += " AND TES = '999' "
        cQuery += " AND LOTE IN (" + cLoteExp + ") "
        
        cQuery    := ChangeQuery(cQuery)
        cAliasDoc := MPSysOpenQuery(cQuery)

        While !(cAliasDoc)->(EoF())

            aAdd(aDocExp,(cAliasDoc)->DOCUMENTO)

            (cAliasDoc)->(DbSkip())

        EndDo

        (cAliasDoc)->(DbCloseArea())

        // Prepara as OPs para a cláusula IN() do SQL
        For nI := 1 To Len(aDocExp)
            cDocs += "'" + aDocExp[nI] + "'" + IIf(nI < Len(aDocExp), ",", "")
        Next nI

        If Empty(cDocs)
            Return
        EndIf

        cQuery := " SELECT * FROM V_MOVIMENTOS"
        cQuery += " WHERE LOCAL = '29' " 
        cQuery += " AND ES = 'E' "
        cQuery += " AND DOCUMENTO IN (" + cDocs + ") "
        
        cQuery    := ChangeQuery(cQuery)
        cAliasLot := MPSysOpenQuery(cQuery)

        While !(cAliasLot)->(EoF())

            aAdd(aLoteExp,(cAliasLot)->LOTE)

            (cAliasLot)->(DbSkip())

        EndDo

        (cAliasLot)->(DbCloseArea())

        // Prepara as OPs para a cláusula IN() do SQL
        For nI := 1 To Len(aLoteExp)
            cLoteDoc += "'" + aLoteExp[nI] + "'" + IIf(nI < Len(aLoteExp), ",", "")
        Next nI
        
        If Empty(cLoteDoc)
            Return
        EndIf

        cQuery := " SELECT "
        cQuery += "   SD2.D2_EMISSAO AS EMISSAO, "
        cQuery += "   SD2.D2_DOC     AS NRNF, "
        cQuery += "   SA1.A1_NOME    AS CLIENTE "
        cQuery += " FROM " + RetSqlName("SD2") + " SD2 "
        cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 "
        cQuery += "   ON  SA1.A1_COD    = SD2.D2_CLIENTE "
        cQuery += "   AND SA1.A1_LOJA   = SD2.D2_LOJA "
        cQuery += "   AND SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
        cQuery += "   AND SA1.D_E_L_E_T_ = ' ' "
        cQuery += " WHERE SD2.D2_FILIAL = '" + xFilial("SD2") + "' "
        cQuery += " AND   SD2.D2_LOTECTL IN (" + cLoteDoc + ") " 
        cQuery += " AND   SD2.D_E_L_E_T_ = ' ' "

        cQuery    := ChangeQuery(cQuery)
        cAliasSD2 := MPSysOpenQuery(cQuery)

        While !(cAliasSD2)->(EoF())

            // [01] EMISSÃO | [02] NR NF | [03] PEFA | [04] CLIENTE
            aAdd(aEmissao, { DToC(SToD((cAliasSD2)->EMISSAO)), ;
                            (cAliasSD2)->NRNF, ;
                            (cAliasSD2)->CLIENTE })

            (cAliasSD2)->(DbSkip())

        EndDo

        (cAliasSD2)->(DbCloseArea())

    Endif 

Return
