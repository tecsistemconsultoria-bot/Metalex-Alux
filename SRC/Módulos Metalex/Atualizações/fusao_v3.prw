#Include "totvs.ch"
#Include "topconn.ch"
#Include "tbiconn.ch"
#Define _crlf Chr(13)+Chr(10)
#Define _cTmDE0 "001"
#Define _cTmRE0 "501"
#Define _cTmDE0Suc "100"
#Define nLingAltTot 72 // altura total da lingoteira (cm)
#Define _cTmRE0Suc "600"
//--------------------------------------------------------------
/*/{Protheus.doc} MyFunction
Description

@param xParam Parameter Description
@return xRet Return Description
@author  - lucas@crintelligence.com.br
@since 25/06/2025
/*/
//--------------------------------------------------------------
User Function zDbgFus3()
	MsApp():New('SIGATST')
	oApp:CreateEnv()
	PtSetTheme("SUNSET")
	oApp:bMainInit:= {|| MsgRun("Configurando ambiente...","Aguarde...",;
		{|| RpcSetEnv("01","0201"), }),;
		U_fusao_v3(),;
		Final("TERMINO NORMAL")}
	__lInternet := .T.
	lMsFinalAuto := .F.
	oApp:lMessageBar:= .T.
	oApp:cModDesc:= 'SIGATST'
	oApp:Activate()
Return Nil
User Function telaFusao()

	Local oFont1 := TFont():New("MS Sans Serif",,038,,.T.,,,,,.F.,.F.)
	Local oSay1
	Local oSay10
	Local oSay11
	Local oSay12
	Local oSay13
	Local oSay14
	Local oSay15
	Local oSay16
	Local oSay17
	Local oSay18
	Local oSay19
	Local oSay2
	Local oSay20
	Local oSay21
	Local oSay22
	Local oSay23
	Local oSay24
	Local oSay25
	Local oSay26
	Local oSay27
	Local oSay28
	Local oSay4
	Local oSay6
	Local oSay7
	Local oSay8
	Local oSay9
	// Depende da U_xFilJoin (SIGACFG\xFilJoin.tlpp) para montar a filial dos joins
	If !FindFunction("U_XFILJOIN")
		MsgStop("O programa xFilJoin.tlpp (SIGACFG) não está compilado no RPO. Compile-o antes de executar esta rotina.", "TELAFUSAO")
		Return
	EndIf

	Private oCodProd
	Private oCodSub
	Private oDescSub
	Private oDescConsumo
	Private oFusao
	Private oRecurso
	Private oHrFinOP
	Private oHrInicio
	Private oHrIniOP
	Private oLiga
	Private oMotParada
	Private oProdVazamento
	Private oDescVazamento
	Private oNome
	Private oOp
	Private oProdReq
	Private oLocalConsumo
	Private oProdSub
	Private oProduto
	Private oDescricao
	Private oUsuario
	Private oDtFinOP
	Private oDtInicio
	Private oDtIniParada
	Private oDtFimParada
	Private oHrIniParada
	Private oHrFimParada
	Private oDtIniOP
	Private oComprimento
	Private oDiametro
	Private oCompriOp
	Private oLastroIni
	Private oPecas
	Private oSucGerada
	Private oSucEstimada
	Private oProdReal
	Private oProdEst
	Private oEscReal
	Private oEscEstimada
	Private oProdRejeitada
	Private oQtdConsumo
	Private oBtnConsumo
	Private oBtnGeracao
	Private oBtnEstCon
	Private oBtnEstGer
	Private oBtnIniciar
	Private oBtnFinalizar
	Private oBtnCancelar
	Private oSaiReal
	Private oSaiEstimada
	Private oLasFinRea
	Private oLasFinEst
	Private oPrmReal
	Private oPrmReal1
	Private oPrmEst
	Private oQtdeSub
	Private oLocalSub
	Private oSH1Destino
	Private oOPDestino
	Private oQtdKg
	Private oQtdPcs
	Private oMoldes
	Private oQtdProg
	Private oPcsPerda
	Private oCargaTot
	Private oEntTotal
	Private oDataBase
	Private dData := dDataBase
	Private oBtnSC2
	Private oBtnSair
	Private oTimer
	Private cTipoOp := ""
	Private cCodProd := ""
	Private cProdVazamento := Space(TamSX3("B1_COD")[1])
	Private cDescVazamento := Space(TamSX3("B1_COD")[1])
	Private cCodLastro := ""
	Private cCodSucGera := Padr("4000005",TamSX3("B1_COD")[1])
	Private cCodEscoria := Padr("4000009",TamSX3("B1_COD")[1])
	Private cCodPoPreto := Padr("4000452",TamSX3("B1_COD")[1])
	Private cProdSucatado := Padr("4000474",TamSX3("B1_COD")[1])
	Private cCodSub := Space(TamSX3("B1_COD")[1])
	Private cDescConsumo := Space(50)
	Private cRecurso := Space(6)
	Private cSH1Destino := Space(6)
	Private cFusao  := Space(5)
	Private cHrFinOP := "00:00"
	Private cHrIniParada := "00:00"
	Private cHrFimParada := "     "
	Private cHrIniOP := "     "
	Private cLiga := ""
	Private cLigaASTM := ""
	Private cVariante := ""
	Private cMotParada := Space(10)
	Private cUsuario := __cUserID
	Private cNome := cUserName
	Private cOp := ""
	Private cOPDestino := ""
	Private cProdReq := Space(TamSX3("B1_COD")[1])
	Private cDescSub := ""
	Private cProduto := Space(TamSX3("B1_COD")[1])
	Private cDescricao := ""
	Private dDtIniParada := Date()
	Private dDtFimParada := Stod('')
	Private dDtIniOP := Date()
	Private dDtFinOP := Date()
	Private nComprimento := 0
	Private nBitola := 7
	Private nCompriOp := 0
	Private nLasIni := 0
	Private nPecas      := 0
	Private nSucGerada := 0
	Private nSucEstimada := 0
	Private nProdReal   := 0
	Private nProdRejeitada   := 0
	Private nProdEst   := 0
	Private nEscReal   := 0
	Private nEscEst   := 0
	Private nQtdConsumo := 0
	Private nSaiReal  := 0
	Private nSaiEst  := 0
	Private nLasFinRea  := 0
	Private nLasFinEst  := 0
	Private nPrmReal     := 0
	Private nPrmEst     := 0
	Private nQtdeSub    := 0
	Private nQtdKg      := 0
	Private nQtdPcs     := 0
	Private nMoldes     := 0
	Private nQtdProg     := 0
	Private nPcsPerda     := 0
	Private nCargaTot   := 0
	Private nEntTotal   := 0
	Private nEmpeno     := 0
	Private cDescProdReq    := Space(50)
	Private cLocalConsumo   := Space(2)
	Private cLocalSub       := Space(2)
	// Private cGet2 := "Define variable value"
	Private cOperacao := "20"
	Private cDescOper := "20 - Fusao"
	Private cStatusCQ := Space(30)
	Private oStatusCQ
	Private oOperacao
	Private oCentro
	Private oGetEmpenos
	Private oGetEnsaios
	Private oGetQualidade
	Private oGetSC2
	Private oGetSH1
	Private oGetSD3
	Private oGetSH6
	Private oGetParadas
	Private oGetPerdas
	Private oDlg
	Private oStatus
	Private oFolderCabecalho
	Private oFolderApontamento
	Private oPnlTemp
	Private oTempLib
	Private oTempMes
	Private oTempAgu
	Private oPnlVazao
	Private oVazArgo
	Private oVazAgua
	Private oPnlVeloc
	Private oVelVaza
	Private oVelRefi
	Private oPnlResumo
	Private oEmpeno
	Private oTipoSucata
	Private nStatus := 1
	Private nTipoSucata := "0"
	Private oLingoteira
	Private lLingoteira := .F.
	Private oSayAltBloco
	Private oAltBloco
	Private nAltBloco := 0
	Private oFiltroFusao
	Private oExibeEncerradas
	Private cFiltroFusao := Space(5)
	Private lExibeEncerradas := .F.
	Private nTempLib := 0
	Private nTempMes := 0
	Private nTempAgu := 0
	Private nVazArgo := 0
	Private nVazAgua := 0
	Private nVelVaza := 0
	Private nVelRefi := 0
	Private _aFator := {}
	Private _lOpAberta := .F.
	Private aTamanho  := MsAdvSize()
	Private nJanLarg    := aTamanho[5]
	Private nJanAltu    := aTamanho[6]
	Private _x := 0

	Private oSayPoPreto
	Private oPoPretoReal
	Private oPoPretoEst
	Private oTibal      
	Private nPoPretoReal := 0
	Private nPoPretoEst  := 0
	Private nConsTibal   := 0

	AADD(_aFator,0)//1
	AADD(_aFator,0)//2
	AADD(_aFator,0)//3
	AADD(_aFator,0.02181)//4
	AADD(_aFator,0.03408)//5
	AADD(_aFator,0.04907)//6
	AADD(_aFator,0.06679)//7
	_aCapacidades := {}
	AADD(_aCapacidades,{"FORNOA",25000})
	AADD(_aCapacidades,{"FORNOB",25000})
	AADD(_aCapacidades,{"FORNOC",30000})
	AADD(_aCapacidades,{"FORNOD",20000})
	AADD(_aCapacidades,{"FORNOF",40000})
	AADD(_aCapacidades,{"FORNOG",50000})


	DbSelectArea("SZH")
	If !fChkDic()
		Return
	EndIf
	DEFINE MSDIALOG oDlg TITLE "Apontamento Fusao - V3.1" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
	oDlg:lMaximized := .T.

	@ 006, 005 SAY oSay1 PROMPT "Programacao" SIZE 043, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 006, 050 CHECKBOX oExibeEncerradas VAR lExibeEncerradas PROMPT "Vis Encerradas?" SIZE 045, 015 OF oDlg COLORS 0, 16777215 PIXEL
	@ 006, 100 SAY oSay1 PROMPT "Fusao?" SIZE 030, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 004, 130 MSGET oFiltroFusao VAR cFiltroFusao SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL
	@ 004, 190 BUTTON oBtnSC2 PROMPT "Filtrar" SIZE 035, 012 OF oDlg PIXEL Action(Processa({||fUpdSC2(),"Atualizando programacao..."}),fFiltrouSC2(),fUpdSH1())
	@ 006, 230 SAY oSay2 PROMPT "Operacao:" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 004, 260 MSGET oOperacao VAR cDescOper SIZE 035, 010 OF oDlg COLORS 0, 16777215 PIXEL READONLY
	// @ 006, 280 SAY oCentro PROMPT 'FUSAO' SIZE 040, 010 OF oDlg COLORS 0, 16777215 PIXEL
	@ 004, 340 BUTTON oBtnFechar PROMPT "&Remover OP" SIZE 045, 012 OF oDlg PIXEL Action(removerOp())
	@ 006, 400 SAY oSay2 PROMPT "Data Base:" SIZE 030, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 004, 440 MSGET oDataBase VAR dData SIZE 040, 010 OF oDlg COLORS 0, 16777215 PIXEL When .F.
	@ 004, 300 BUTTON oBtnSair PROMPT "&Fechar" SIZE 030, 012 OF oDlg PIXEL Action(oDlg:end())
	// @ 004, 400 BUTTON oBtnFechar PROMPT "&Fechar" SIZE 042, 012 OF oDlg PIXEL Action(oDlg:end())

	// @ 005, 485 FOLDER oFolderCabecalho SIZE 330, 130 OF oDlg ITEMS "Selecao","." COLORS 0, 16777215 PIXEL

	@ 005, 490 SAY oSay17 PROMPT "Responsavel:" SIZE 045, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 004, 535 MSGET oUsuario VAR cUsuario SIZE 038, 010 OF oDlg COLORS 0, 16777215 PIXEL When .F.
	@ 004, 585 MSGET oNome VAR cNome SIZE 070, 010 OF oDlg COLORS 0, 16777215 PIXEL When .F.
	@ 005, 660 BUTTON oBtnIniciar PROMPT "&Iniciar Fusao" SIZE 042, 012 OF oDlg PIXEL Action(Processa({||iniciarFusao(),"Iniciando fusao..."})) When _lOpAberta
	@ 005, 710 BUTTON oBtnFinalizar PROMPT "Finali&zar Fusao" SIZE 042, 012 OF oDlg PIXEL Action(Processa({||finalizarFusao(),"Finalizando fusao..."})) When (_lOpAberta .and. !Empty(cFusao))
	@ 005, 760 BUTTON oBtnCancelar PROMPT "&Cancelar Inicio" SIZE 042, 012 OF oDlg PIXEL Action(Processa({||estornarSD3("Total","",""),"Cancelando fusao..."})) When (_lOpAberta .and. !Empty(cFusao))

	@ 020, 485 MSPANEL oFolderCabecalho PROMPT "" SIZE  330, 115 OF oDlg COLORS 255, 16777215 RAISED
	@ 005, 005 SAY oSay2 PROMPT "Produto:" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 004, 035 MSGET oProduto VAR cProduto SIZE 050, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL when .F.
	@ 004, 090 MSGET oDescricao VAR cDescricao SIZE 100, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL when .F.
	// @ 010, 100 MSCOMBOBOX oStatus VAR nStatus ITEMS {"1=Programada","2=Iniciada","3=Parada","4=Finalizada"} SIZE 072, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL READONLY
	@ 015, 220 SAY oSay27 PROMPT "% RM:" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 005, 250 MSGET oPrmReal1 VAR nPrmReal SIZE 035, 020 OF oFolderCabecalho COLORS 0, 4227327 FONT oFont1 PIXEL Picture "@E 999.99"
	@ 035, 220 SAY oSay2 PROMPT "CQ:" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 034, 250 MSGET oStatusCQ VAR cStatusCQ SIZE 060, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL

	@ 020, 005 SAY oSay14 PROMPT "OP:" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 019, 035 MSGET oOp VAR cOp SIZE 060, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL When .F.
	@ 020, 100 SAY oSay19 PROMPT "Pecas:" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 019, 140 MSGET oPecas VAR nQtdProg SIZE 060, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL PICTURE "@E 999" When .F.

	@ 035, 005 SAY oSay18 PROMPT "Forno:" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 034, 035 MSGET oRecurso VAR cRecurso SIZE 060, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL F3 "SH1" valid(validarRecurso()) When _lOpAberta
	@ 035, 100 SAY oSay18 PROMPT "Fusao:" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 034, 140 MSGET oFusao VAR cFusao SIZE 030, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL When .F.

	@ 050, 005 SAY oSay7 PROMPT "Destino" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 049, 040 MSGET oSH1Destino VAR cSH1Destino SIZE 045, 010 OF oFolderCabecalho COLORS 0, 16777215 PICTURE "@!" PIXEL F3 "SH1" When (cTipoOp=="T".and._lOpAberta) valid(validarDestino())
	@ 050, 100 SAY oSay7 PROMPT "OP Destino" SIZE 040, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 049, 140 MSGET oOpDestino VAR cOpDestino SIZE 045, 010 OF oFolderCabecalho COLORS 0, 16777215 PIXEL When .F.
	@ 050, 200 BUTTON oBtnItem PROMPT "Importar Carga Fria" SIZE 090, 012 OF oFolderCabecalho PIXEL action(iif (u_ConsCarga(cOp),fUpdSD3(),nil))

	@ 065, 005 SAY oSay15 PROMPT "Liga:" SIZE 025, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 075, 005 MSGET oLiga VAR cLiga SIZE 080, 020 OF oFolderCabecalho COLORS 0, 16777215 FONT oFont1 PIXEL When .F.
	@ 065, 090 SAY oSay16 PROMPT "Diametro (pol):" SIZE 045, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 075, 090 MSGET oDiametro VAR nBitola SIZE 080, 020 OF oFolderCabecalho COLORS 0, 16777215 FONT oFont1 PIXEL PICTURE "@E 9" When .F.
	@ 065, 180 SAY oSay16 PROMPT "Comprimento (mm):" SIZE 045, 007 OF oFolderCabecalho COLORS 0, 16777215 PIXEL
	@ 075, 180 MSGET oCompriOp VAR nCompriOp SIZE 080, 020 OF oFolderCabecalho COLORS 0, 16777215 FONT oFont1 PIXEL PICTURE "@E 9999" When .F.

	// @ 056, 450 BUTTON oBtnDesvincular PROMPT "&Desvincular" SIZE 042, 012 OF oFolderCabecalho PIXEL Action(desiniciarFusao())


	fGetProgramacao()
	@ 200, 004 SAY oSay19 PROMPT "Monitoramento dos fornos:" SIZE 150, 007 OF oDlg COLORS 0, 16777215 PIXEL
	fGetSH1()
	fUpdSH1()

	@ 140, 355 FOLDER oFolderApontamento SIZE 460, 200 OF oDlg ITEMS "Carga","Sucata Gerada","Ocorrencias","Qualidade","Empeno","Producao","EPP","Vazamento" COLORS 0, 16777215 PIXEL

	//Geral - Resumo
	@ 215, 005 MSPANEL oPnlResumo PROMPT "Total (Ton)" SIZE  340, 200 OF oDlg COLORS 0, 16577215 RAISED
	// @ 001, 005 GROUP oGroup1 TO 190, 250 PROMPT "Total (Ton)" OF oPnlResumo COLOR 0, 16777215 PIXEL
	@ 005, 085 SAY oSay23 PROMPT "Realizado" SIZE 050, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 005, 150 SAY oSay23 PROMPT "Estimado" SIZE 050, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 005, 220 SAY oSay23 PROMPT "Capacidade Forno" SIZE 050, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 020, 220 SAY oSay23 PROMPT _aCapacidades[1,1]+ ": "+Transform(_aCapacidades[1,2],"@E 99,999.99") SIZE 120, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 035, 220 SAY oSay23 PROMPT _aCapacidades[2,1]+ ": "+Transform(_aCapacidades[2,2],"@E 99,999.99") SIZE 120, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 050, 220 SAY oSay23 PROMPT _aCapacidades[3,1]+ ": "+Transform(_aCapacidades[3,2],"@E 99,999.99") SIZE 120, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 065, 220 SAY oSay23 PROMPT _aCapacidades[4,1]+ ": "+Transform(_aCapacidades[4,2],"@E 99,999.99") SIZE 120, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 080, 220 SAY oSay23 PROMPT _aCapacidades[5,1]+ ": "+Transform(_aCapacidades[5,2],"@E 99,999.99") SIZE 120, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 095, 220 SAY oSay23 PROMPT _aCapacidades[6,1]+ ": "+Transform(_aCapacidades[6,2],"@E 99,999.99") SIZE 120, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL

	@ 020, 018 SAY oSay23 PROMPT "Lastro Inicial (-):" SIZE 050, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 019, 085 MSGET oLastroIni VAR nLasIni SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	@ 035, 018 SAY oSay24 PROMPT "Carga (-):" SIZE 043, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 034, 085 MSGET oCargaTot VAR nCargaTot SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	@ 050, 018 SAY oSay25 PROMPT "Entrada Total (=):" SIZE 047, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 049, 085 MSGET oEntTotal VAR nEntTotal SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY

	@ 070, 018 SAY oSay25 PROMPT "Sucata Gerada (+):" SIZE 047, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 069, 085 MSGET oSucGerada VAR nSucGerada SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	// @ 069, 150 MSGET oSucEstimada VAR nSucEstimada SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 999,999.99"
	@ 085, 018 SAY oSay26 PROMPT "Produto Acabado(+):" SIZE 060, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 084, 085 MSGET oProdReal VAR nProdReal SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	@ 084, 150 MSGET oProdEst VAR nProdEst SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY

	@ 100, 018 SAY oSayPoPreto PROMPT "Pó preto (+):" SIZE 050, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 099, 085 MSGET oPoPretoReal VAR nPoPretoReal SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	@ 099, 150 MSGET oPoPretoEst VAR nPoPretoEst SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY

	@ 115, 018 SAY oSay27 PROMPT "Escoria (+):" SIZE 046, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 114, 085 MSGET oEscReal VAR nEscReal SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	@ 114, 150 MSGET oEscEstimada VAR nEscEst SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY

	@ 130, 018 SAY oSay26 PROMPT "Produto Rejeitado(+):" SIZE 060, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 129, 085 MSGET oProdRejeitada VAR nProdRejeitada SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	@ 129, 150 MSGET oProdEst VAR nProdEst SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY

	@ 145, 018 SAY oSay27 PROMPT "Saida Total (=):" SIZE 046, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 144, 085 MSGET oSaiReal VAR nSaiReal SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	// @ 144, 150 MSGET oSaiEstimada VAR nSaiEst SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 999,999.99" READONLY

	@ 160, 220 SAY oSay27 PROMPT "Tibal (+):" SIZE 050, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 159, 250 MSGET oTibal VAR nConsTibal SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY

	@ 170, 018 SAY oSay27 PROMPT "Lastro Final:" SIZE 046, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 169, 085 MSGET oLasFinRea VAR nLasFinRea SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	// @ 169, 150 MSGET oLasFinEst VAR nLasFinEst SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 999,999.99" READONLY

	@ 185, 018 SAY oSay27 PROMPT "% RM:" SIZE 046, 007 OF oPnlResumo COLORS 0, 16777215 PIXEL
	@ 184, 085 MSGET oPrmReal VAR nPrmReal SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY
	@ 184, 150 MSGET oPrmEst VAR nPrmEst SIZE 060, 010 OF oPnlResumo COLORS 0, 16777215 PIXEL Picture "@E 99,999,999.99" READONLY

	//carga
	// @ 005, 004 SAY oSay3 PROMPT "Codigo:" SIZE 025, 007 OF oFolderApontamento:aDialogs[1] COLORS 0, 16777215 PIXEL
	// @ 009, 050 BUTTON oBtnConsumo PROMPT "&Pesquisa" SIZE 040, 012 OF oFolderApontamento:aDialogs[1] PIXEL Action(Processa({||consultaEstoque(),"Consulta Produto..."}))
	@ 005, 005 BUTTON oBtnConsumo PROMPT "Co&digo" SIZE 025, 012 OF oFolderApontamento:aDialogs[1] PIXEL Action(uEstFusao()) When (_lOpAberta .and. !Empty(cFusao))
	@ 005, 050 MSGET oProdReq VAR cProdReq SIZE 040, 010 OF oFolderApontamento:aDialogs[1] COLORS 0, 16777215 PIXEL Valid(validaProdReq(cProdReq)) When .F.
	@ 005, 100 MSGET oDescReq VAR cDescProdReq SIZE 155, 010 OF oFolderApontamento:aDialogs[1] COLORS 0, 16777215 PIXEL When .F.
	@ 020, 004 SAY oSay4 PROMPT "Local:" SIZE 040, 007 OF oFolderApontamento:aDialogs[1] COLORS 0, 16777215 PIXEL
	@ 020, 050 MSGET oLocalConsumo VAR cLocalConsumo SIZE 020, 010 OF oFolderApontamento:aDialogs[1] COLORS 0, 16777215 PIXEL When .F.
	@ 035, 004 SAY oSay4 PROMPT "Qtde (kg):" SIZE 040, 007 OF oFolderApontamento:aDialogs[1] COLORS 0, 16777215 PIXEL
	@ 035, 050 MSGET oQtdConsumo VAR nQtdConsumo SIZE 060, 010 OF oFolderApontamento:aDialogs[1] PICTURE "@E 999,999.99" COLORS 0, 16777215 PIXEL
	@ 035, 132 BUTTON oBtnConsumo PROMPT "&Confirmar Consumo" SIZE 060, 012 OF oFolderApontamento:aDialogs[1] PIXEL Action(Processa({||confirmarConsumo(),"Efetivando consumo..."})) When (_lOpAberta .and. !Empty(cFusao))
	@ 035, 200 BUTTON oBtnEstCon PROMPT "&Estornar Consumo" SIZE 060, 012 OF oFolderApontamento:aDialogs[1] PIXEL Action(Processa({||estornarSD3("Consumo","501",""),"Estornando consumo..."})) When (_lOpAberta .and. !Empty(cFusao))
	fGetSD3()
	fUpdSD3()

	//Sucata Gerada
	@ 005, 005 SAY oSay8 PROMPT "Tipo:" SIZE 025, 007 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL
	@ 005, 035 MSCOMBOBOX oTipoSucata VAR nTipoSucata ITEMS {"0=Escolha o tipo de geracao","1=Escoria","2=Processo"} SIZE 100, 010 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL Valid(validaTipoSucata()) When (_lOpAberta .and. !Empty(cFusao))
	@ 006, 140 CHECKBOX oLingoteira VAR lLingoteira PROMPT "Lingoteira" SIZE 050, 010 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL When (_lOpAberta .and. !Empty(cFusao) .and. nTipoSucata == "2")
	oLingoteira:bChange := {|| fLingoteira()}
	oLingoteira:Hide()
	@ 020, 005 SAY oSay8 PROMPT "Codigo:" SIZE 025, 007 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL
	@ 020, 035 MSGET oCodSub VAR cCodSub SIZE 060, 010 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL When .F.
	@ 020, 100 MSGET oDescSub VAR cDescSub SIZE 001, 010 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL When .F.
	@ 035, 005 SAY oSay9 PROMPT "Qtde (kg):" SIZE 025, 007 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL
	@ 035, 035 MSGET oQtdeSub VAR nQtdeSub SIZE 060, 010 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL Picture "@E 999,999.99" When (_lOpAberta .and. !Empty(cFusao) .and. !lLingoteira)
	@ 035, 105 SAY oSayAltBloco PROMPT "Altura do bloco (cm):" SIZE 055, 007 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL
	@ 035, 160 MSGET oAltBloco VAR nAltBloco SIZE 040, 010 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL Picture "@E 999.99" Valid(nAltBloco >= 0 .and. fLingoteira()) When (_lOpAberta .and. !Empty(cFusao) .and. lLingoteira)
	oSayAltBloco:Hide()
	oAltBloco:Hide()
	@ 050, 005 SAY oSay9 PROMPT "Local:" SIZE 025, 007 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL
	@ 050, 035 MSGET oLocalSub VAR cLocalSub SIZE 060, 010 OF oFolderApontamento:aDialogs[2] COLORS 0, 16777215 PIXEL When .F. //F3 "NNR"
	@ 050, 135 BUTTON oBtnGeracao PROMPT "&Confirmar Geracao" SIZE 060, 012 OF oFolderApontamento:aDialogs[2] PIXEL Action(Processa({||confirmarGeracao(),"Efetivando consumo..."})) When (_lOpAberta .and. !Empty(cFusao))
	@ 050, 200 BUTTON oBtnEstGer PROMPT "&Estornar Geracao" SIZE 060, 012 OF oFolderApontamento:aDialogs[2] PIXEL Action(Processa({||estornarSD3("Geracao","001",""),"Estornando consumo..."})) When (_lOpAberta .and. !Empty(cFusao))
	fGetSucata()
	//Ocorrencias
	@ 011, 005 SAY oSay10 PROMPT "Data Inicio:" SIZE 034, 007 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL
	@ 010, 050 MSGET oDtIniParada VAR dDtIniParada SIZE 060, 010 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL
	@ 011, 125 SAY oSay11 PROMPT "Hora Inicio:" SIZE 035, 007 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL
	@ 010, 170 MSGET oHrIniParada VAR cHrIniParada SIZE 060, 010 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL Picture "99:99"
	@ 026, 005 SAY oSay10 PROMPT "Data Final:" SIZE 034, 007 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL
	@ 025, 050 MSGET oDtFimParada VAR dDtFimParada SIZE 060, 010 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL
	@ 026, 125 SAY oSay11 PROMPT "Hora Final:" SIZE 035, 007 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL
	@ 025, 170 MSGET oHrFimParada VAR cHrFimParada SIZE 060, 010 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL Picture "99:99"
	@ 041, 005 SAY oSay12 PROMPT "Motivo:" SIZE 025, 007 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL
	@ 040, 050 MSGET oMotParada VAR cMotParada SIZE 060, 010 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL F3 "CYN004"
	@ 065, 010 BUTTON oBtnIniciar PROMPT "&Iniciar" SIZE 060, 012 OF oFolderApontamento:aDialogs[3] PIXEL Action(Processa({||iniciarParada(),"Efetivando inicio..."}))
	@ 065, 080 BUTTON oBtnFinalizar PROMPT "&Finalizar" SIZE 060, 012 OF oFolderApontamento:aDialogs[3] PIXEL Action(Processa({||finalizarParada(),"Efetivando Termino..."}))
	@ 065, 160 BUTTON oBtnFinalizar PROMPT "&Excluir" SIZE 060, 012 OF oFolderApontamento:aDialogs[3] PIXEL Action(Processa({||excluirParada(),"Excluir parada..."}))
	@ 078, 005 SAY oSay13 PROMPT "Paradas:" SIZE 025, 007 OF oFolderApontamento:aDialogs[3] COLORS 0, 16777215 PIXEL
	fGetOcorrencias()
	fUpdSh6Paradas()
	//Qualidade
	@ 010, 005 SAY oSay28 PROMPT "Dados da Amostra" SIZE 049, 007 OF oFolderApontamento:aDialogs[4] COLORS 0, 16777215 PIXEL
	// @ 009, 070 MSGET oStatusCQ VAR cStatusCQ SIZE 060, 010 OF oFolderApontamento:aDialogs[4] COLORS 0, 16777215 PIXEL
	// @ 010, 065 SAY oSay20 PROMPT "Produto Vazamento:" SIZE 035, 007 OF oFolderApontamento:aDialogs[4] COLORS 0, 16777215 PIXEL
	@ 010, 080 BUTTON oBtnConsumo PROMPT "Produto Vazamento" SIZE 050, 012 OF oFolderApontamento:aDialogs[4] PIXEL  Action(codigosFusao()) When (_lOpAberta .and. !Empty(cFusao))
	@ 009, 150 MSGET oProdVazamento VAR cProdVazamento SIZE 040, 010 OF oFolderApontamento:aDialogs[4] COLORS 0, 16777215 PIXEL When .F.
	@ 009, 200 MSGET oDescVazamento VAR cDescVazamento SIZE 120, 010 OF oFolderApontamento:aDialogs[4] COLORS 0, 16777215 PIXEL When .F.
	@ 009, 350 BUTTON oBtnVazamento PROMPT "&Ler Dados Spectrometro" SIZE 070, 012 OF oFolderApontamento:aDialogs[4] PIXEL Action(Processa({||lerSpectro(),"Lendo Spectro..."}))
	fGetQualidade()
	fUpdSZ8()

	//Empeno
	@ 010, 005 SAY oSay20 PROMPT "Empeno (mm)" SIZE 047, 007 OF oFolderApontamento:aDialogs[5] COLORS 0, 16777215 PIXEL
	@ 009, 050 MSGET oEmpeno VAR nEmpeno SIZE 030, 010 OF oFolderApontamento:aDialogs[5] COLORS 0, 16777215 PIXEL PICTURE "@E 9.9" When _lOpAberta .and. !Empty(cFusao)
	@ 009, 100 BUTTON oBtnEmpeno PROMPT "&Salvar" SIZE 060, 012 OF oFolderApontamento:aDialogs[5] PIXEL Action(Processa({||salvarEmpeno(),"Salvando empeno..."})) When _lOpAberta .and. !Empty(cFusao)
	fGetEmpenos()
	//Producao
	@ 005, 005 SAY oSay21 PROMPT "Data Inicial:" SIZE 034, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 004, 040 MSGET oDtIniOP VAR dDtIniOP SIZE 050, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL Valid(gravarProducao()) When _lOpAberta .and. !Empty(cFusao)
	@ 004, 100 MSGET oHrIniOP VAR cHrIniOP SIZE 020, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL Picture "99:99"  Valid(gravarProducao()) When _lOpAberta .and. !Empty(cFusao)
	@ 025, 005 SAY oSay22 PROMPT "Data Final:" SIZE 034, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 024, 040 MSGET oDtFinOP VAR dDtFinOP SIZE 050, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL Valid(gravarProducao()) When _lOpAberta .and. !Empty(cFusao)
	@ 024, 100 MSGET oHrFinOP VAR cHrFinOP SIZE 020, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL Picture "99:99" Valid(gravarProducao()) When _lOpAberta .and. !Empty(cFusao)
	@ 005, 135 SAY oSay6 PROMPT "Qtde programada (pc)" SIZE 045, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 004, 195 MSGET oQtdProg VAR nQtdProg SIZE 030, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL PICTURE "99" When .F.
	@ 005, 235 SAY oSay6 PROMPT "Moldes abertos (pc)" SIZE 060, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 004, 295 MSGET oMoldes VAR nMoldes SIZE 030, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL PICTURE "99" When (cTipoOp!="T".and._lOpAberta.and. !Empty(cFusao)) valid(gravarProducao())
	@ 020, 235 SAY oSay6 PROMPT "Qtde produzida (pc)" SIZE 060, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 019, 295 MSGET oQtdPcs VAR nQtdPcs SIZE 030, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL PICTURE "99" When (cTipoOp!="T".and._lOpAberta.and. !Empty(cFusao)) valid(gravarProducao())
	@ 040, 235 SAY oSay7 PROMPT "Qtde (kg)" SIZE 025, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 039, 295 MSGET oQtdKg VAR nQtdKg SIZE 030, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL PICTURE "@E 99,999.99" When (cTipoOp=="T".and._lOpAberta.and. !Empty(cFusao)) Valid(gravarProducao())
	@ 020, 335 SAY oSay6 PROMPT "Perda (pc)" SIZE 045, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 019, 395 MSGET oPcsPerda VAR nPcsPerda SIZE 030, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL PICTURE "99" When .F.
	@ 040, 335 SAY oSay7 PROMPT "Perda (kg)" SIZE 025, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 039, 395 MSGET oQtdKg VAR nProdRejeitada SIZE 030, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL PICTURE "@E 99,999.99" When .F.
	@ 020, 135 SAY oSay20 PROMPT "Comprimento (mm)" SIZE 047, 007 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL
	@ 019, 195 MSGET oComprimento VAR nComprimento SIZE 030, 010 OF oFolderApontamento:aDialogs[6] COLORS 0, 16777215 PIXEL PICTURE "@E 9999" When (cTipoOp!="T".and._lOpAberta.and. !Empty(cFusao)) Valid(gravarProducao())
	// @ 036, 250 BUTTON oBtnSC2 PROMPT "Confirmar" SIZE 042, 012 OF oFolderApontamento:aDialogs[6] PIXEL Action(Processa({||gravarProducao(),"Apontando producao..."}))

	fGetProducao()
	fUpdSH6()
	//8-EPP
	// @ 005, 005 SAY oSay21 PROMPT "Temperatura C" SIZE 050, 007 OF oFolderApontamento:aDialogs[7] COLORS 0, 16777215 PIXEL
	@ 005, 005 MSPANEL oPnlTemp PROMPT "Temperatura C" SIZE  100, 050 OF oFolderApontamento:aDialogs[7] COLORS 5000, 16777215 RAISED

	@ 010, 005 SAY oSay21 PROMPT "Lib Forno:" SIZE 025, 007 OF oPnlTemp COLORS 0, 16777215 PIXEL
	@ 020, 005 MSGET oTempLib VAR nTempLib SIZE 025, 010 OF oPnlTemp COLORS 0, 16777215 PIXEL Picture "999" READONLY
	@ 010, 040 SAY oSay21 PROMPT "Mesa:" SIZE 025, 007 OF oPnlTemp COLORS 0, 16777215 PIXEL
	@ 020, 040 MSGET oTempMes VAR nTempMes SIZE 025, 010 OF oPnlTemp COLORS 0, 16777215 PIXEL Picture "999" READONLY
	@ 010, 075 SAY oSay21 PROMPT "Agua:" SIZE 025, 007 OF oPnlTemp COLORS 0, 16777215 PIXEL
	@ 020, 075 MSGET oTempAgu VAR nTempAgu SIZE 025, 010 OF oPnlTemp COLORS 0, 16777215 PIXEL Picture "999" READONLY

	@ 005, 110 MSPANEL oPnlVazao PROMPT "Vazao" SIZE  100, 050 OF oFolderApontamento:aDialogs[7] COLORS 1000, 16777215 RAISED
	@ 010, 005 SAY oSay21 PROMPT "Argonio (NL/min):" SIZE 050, 007 OF oPnlVazao COLORS 0, 16777215 PIXEL
	@ 020, 015 MSGET oVazArgo VAR nVazArgo SIZE 025, 010 OF oPnlVazao COLORS 0, 16777215 PIXEL Picture "9999" READONLY
	@ 010, 055 SAY oSay21 PROMPT "Agua (m³/h):" SIZE 050, 007 OF oPnlVazao COLORS 0, 16777215 PIXEL
	@ 020, 055 MSGET oVazAgua VAR nVazAgua SIZE 025, 010 OF oPnlVazao COLORS 0, 16777215 PIXEL Picture "9999" READONLY

	@ 005, 210 MSPANEL oPnlVeloc PROMPT "Velocidade mm/min" SIZE  100, 050 OF oFolderApontamento:aDialogs[7] COLORS 1000, 16777215 RAISED
	@ 010, 005 SAY oSay21 PROMPT "Vazamento:" SIZE 050, 007 OF oPnlVeloc COLORS 0, 16777215 PIXEL
	@ 020, 015 MSGET oVelVaza VAR nVelVaza SIZE 025, 010 OF oPnlVeloc COLORS 0, 16777215 PIXEL Picture "9999" READONLY
	@ 010, 055 SAY oSay21 PROMPT "Refinador:" SIZE 050, 007 OF oPnlVeloc COLORS 0, 16777215 PIXEL
	@ 020, 055 MSGET oVelRefi VAR nVelRefi SIZE 025, 010 OF oPnlVeloc COLORS 0, 16777215 PIXEL Picture "9999" READONLY

	fGetVazamento()


	// oGetSC2:SetFocus(/*nHandle*/)
	DEFINE TIMER oTimer INTERVAL 500 ACTION calculaBalanco() OF oDlg
	// oTimer:Activate()

	ACTIVATE MSDIALOG oDlg CENTERED

Return

//------------------------------------------------
Static Function fGetProgramacao()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	//Alterar colunas da lista de OP por data, OP, forno, liga, Bitola, qt plan, num peças plan
	Local aFields := {"C2_OK","C2_DATPRI","C2_OP","C2_RECURSO","B1_XGRLIGA","B1_XVARIAN","B1_XBITOLA","B1_XCOMPRI","C2_QUANT","C2_QTSEGUM","C2_XFUSAO","C2_OBS","B1_DESC","C2_QUJE","C2_LOCAL","C2_DATRF","C2_XSEQ","C2_PRODUTO","B1_TIPO","C2_EMISSAO","C2_DATPRF","C2_XDTPROD","C2_XOPDEST","C2_XSH1DES","C2_XJUSTIF"}
	Local aAlterFields := {}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetSC2 := MsNewGetDados():New( 025, 005, 135, 480, /*GD_INSERT+GD_DELETE+GD_UPDATE*/, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,1, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aHeaderEx, aColsEx)
	oGetSC2:BChange := {||changeSC2()}
	oGetSC2:oBrowse:blDblClick := {||oBtnIniciar:SetFocus()}
	oGetSC2:oBrowse:lUseDefaultColors := .F.
	oGetSC2:oBrowse:SetBlkBackColor({|| fTrocaCor(oGetSC2:nAt)[1]})
	oGetSC2:oBrowse:SetBlkColor({|| fTrocaCor(oGetSC2:nAt)[2]})

	fUpdSC2()
Return

Static Function fTrocaCor(nLinha)

	Local nCorFundo, nCorTexto
	Local nLine  := nLinha
	Local nPosFusao := aScan(oGetSC2:aHeader, {|x| Alltrim(x[2]) == "C2_XFUSAO"})
	Local nPosLocal := aScan(oGetSC2:aHeader, {|x| Alltrim(x[2]) == "C2_LOCAL"})
	Local cFusaoSC2 := oGetSC2:aCols[nLine, nPosFusao]
	Local cLocalSC2 := oGetSC2:aCols[nLine, nPosLocal]

	If !Empty(GdFieldGet("C2_DATRF",nLinha,,oGetSC2:aHeader,oGetSC2:aCols))
		nCorFundo := CLR_GRAY
		nCorTexto := CLR_WHITE
	ElseIf substr(cLocalSC2,1,1) == "L"
		// nCorFundo := RGB(47, 79, 47)
		nCorFundo := RGB(139, 255, 121)
		nCorTexto := CLR_BLACK
	ElseIf Empty(cFusaoSC2) /*Vermelho*/
		// nCorFundo := RGB(47, 79, 47)
		nCorFundo := RGB(249, 255, 174)
		nCorTexto := CLR_BLACK
	ElseIf !Empty(cFusaoSC2)  /*Verde*/
		nCorFundo := RGB(139, 255, 121)
		nCorFundo := RGB(249, 255, 174)
		nCorTexto := CLR_BLACK
	Else /*Amarelo*/
		nCorFundo := RGB(255, 174, 174)
		nCorTexto := CLR_BLACK
	EndIf

Return{nCorFundo,nCorTexto}

Static Function fGetSH1()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := {"H1_CODIGO","H1_DESCRI","H1_XFUSAO","H1_XOPCORR","H1_XCODLAS","B2_QATU"}
	Local aAlterFields := {}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetSH1 := MsNewGetDados():New( 140, 005, 215, 345, /*GD_INSERT+GD_DELETE+GD_UPDATE*/, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aHeaderEx, aColsEx)
	// oGetSH1:BChange := {||changeSC2()}
	fUpdSH1()
Return

Static Function fUpdSC2()

	Local cQry := ""
	Local _aLinha := {}
	Local _x := 0
	cQry := "SELECT '' C2_OK,C2_XSEQ,C2_RECURSO,C2_NUM+C2_ITEM+C2_SEQUEN C2_OP,C2_LOCAL,C2_XFUSAO,C2_PRODUTO,B1_DESC,B1_XBITOLA,B1_XCOMPRI,B1_XGRLIGA,B1_XVARIAN,B1_TIPO,C2_EMISSAO,C2_DATPRI,C2_DATPRF,C2_DATRF,C2_QUANT,C2_QUJE,C2_QTSEGUM,C2_OBS,C2_XDTPROD,C2_XOPDEST,C2_XSH1DES,C2_XJUSTIF " + _crlf
	cQry += "FROM "+RetSQLName("SC2")+" SC2 WITH (NOLOCK) " + _crlf
	cQry += "   INNER JOIN "+RetSQLName("SB1") +" SB1 WITH (NOLOCK) ON SB1.D_E_L_E_T_='' AND " + U_xFilJoin("SB1","C2_FILIAL") + " AND B1_COD=C2_PRODUTO  " + _crlf //AND B1_FILIAL=SUBSTRING(C2_FILIAL,1,2)
	cQry += "WHERE SC2.D_E_L_E_T_='' AND C2_FILIAL='"+cFilAnt+"' " + _crlf
	cQry += "AND C2_RECURSO NOT IN ('CARFRI','RECLAS','') " +_crlf
	cQry += "AND EXISTS (SELECT 1 FROM SG2010 SG2 WITH (NOLOCK) "
	cQry += "WHERE SG2.D_E_L_E_T_='' AND " + U_xFilJoin("SG2","C2_FILIAL") + " "
	cQry += "AND G2_OPERAC='20' AND G2_PRODUTO=C2_PRODUTO) " + _crlf
	If !lExibeEncerradas
		cQry += "AND C2_DATRF='' " + _crlf
	EndIf
	If !Empty(cFiltroFusao)
		cQry += "AND C2_XFUSAO LIKE '%"+Alltrim(cFiltroFusao)+"%' " + _crlf
	EndIf

	cQry += "ORDER BY C2_DATPRI DESC,C2_NUM,C2_RECURSO  " + _crlf
	conout(cQry)
	TcQuery cQry New Alias "SC2X"
	TCSetField("SC2X","C2_EMISSAO","D",/*nSize*/,/*nPrecision*/)
	TCSetField("SC2X","C2_DATPRI","D",/*nSize*/,/*nPrecision*/)
	TCSetField("SC2X","C2_DATPRF","D",/*nSize*/,/*nPrecision*/)
	TCSetField("SC2X","C2_DATRF","D",/*nSize*/,/*nPrecision*/)
	TCSetField("SC2X","C2_XDTPROD","D",/*nSize*/,/*nPrecision*/)
	TCSetField("SC2X","C2_XDTPAR","D",/*nSize*/,/*nPrecision*/)
	DbSelectArea("SC2X")
	DbGotop()
	_aStru := oGetSC2:aHeader
	If  !SC2X->(Eof())
		oGetSC2:aCols := {}
		While !SC2X->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,SC2X->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGetSC2:aCols,_aLinha)
			SC2X->(DbSkip())
		EndDo
	Else
		oGetSC2:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGetSC2:aCols,_aLinha)
	EndIf
	SC2X->(DbCloseArea())
	oGetSC2:Refresh()
Return
Static Function fUpdSH1()

	Local cQry := ""
	Local _aLinha := {}
	Local _x := 0
	cQry := "SELECT H1_CODIGO,H1_DESCRI,H1_XFUSAO,H1_XOPCORR,H1_XCODLAS,B2_QATU " + _crlf
	cQry += "FROM "+RetSQLName("SH1")+" SH1 WITH (NOLOCK) " + _crlf
	cQry += "   LEFT JOIN "+RetSQLName("SB2")+" SB2 WITH (NOLOCK) ON SB2.D_E_L_E_T_='' AND B2_FILIAL='"+cFilAnt+"'  "+_crlf
	cQry += "   AND B2_LOCAL=H1_XLOCLAS "+_crlf
	cQry += "   AND B2_COD=H1_XCODLAS AND B2_QATU>0 " + _crlf
	cQry += "WHERE SH1.D_E_L_E_T_='' AND H1_FILIAL='"+cFilAnt+"' " + _crlf
	cQry += "AND H1_CODIGO LIKE 'FORNO%' "
	cQry += "ORDER BY H1_CODIGO " + _crlf
	conout(cQry)
	TcQuery cQry New Alias "SH1X"
	DbSelectArea("SH1X")
	DbGotop()
	_aStru := oGetSH1:aHeader
	If  !SH1X->(Eof())
		oGetSH1:aCols := {}
		While !SH1X->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,SH1X->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGetSH1:aCols,_aLinha)
			SH1X->(DbSkip())
		EndDo
	Else
		oGetSH1:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGetSH1:aCols,_aLinha)
	EndIf
	SH1X->(DbCloseArea())
	oGetSH1:Refresh()
Return
Static Function fUpdSZ8()

	Local cQry := ""
	Local _aLinha := {}
	Local _x := 0
	cStatusCQ := "Aprovado"
	oStatusCQ:nClrPane := RGB(144,232,144)
	oStatusCQ:nClrText := CLR_BLACK
	cQry := "SELECT Z7_ENSAIO,Z7_NOMINAL,Z7_MIN,Z7_MAX,ISNULL(Z8_REAL,0) Z8_REAL,ISNULL(Z8_FUSAO,'') Z8_FUSAO ,ISNULL(Z8_DTHR,'') Z8_DTHR " + _crlf
	cQry += "FROM "+RetSQLName("SZ7")+" SZ7 WITH (NOLOCK) " + _crlf
	cQry += "   LEFT JOIN "+RetSQLName("SZ8")+" SZ8 WITH (NOLOCK) ON SZ8.D_E_L_E_T_='' AND " + U_xFilJoin("SZ8","Z7_FILIAL","SZ8") + " AND Z8_AMOSTRA='01' AND Z8_ENSAIO=Z7_ENSAIO AND Z8_FUSAO='"+cFusao+"' " + _crlf
	cQry += "   AND Z8_DTHR=(SELECT MAX(Z8_DTHR) ULTIMA FROM SZ8010 SZ8L WITH (NOLOCK) WHERE SZ8L.Z8_FILIAL=SZ8.Z8_FILIAL AND SZ8L.Z8_FUSAO=SZ8.Z8_FUSAO AND SZ8L.Z8_AMOSTRA='01'  AND SZ8L.D_E_L_E_T_ = '' ) " + _crlf
	cQry += "WHERE SZ7.D_E_L_E_T_='' AND Z7_FILIAL='"+cFilAnt+"' AND Z7_GRLIGA='"+cLigaASTM+"' AND Z7_VARIAN='"+cVariante+"' " + _crlf
	cQry += "ORDER BY Z7_ENSAIO " + _crlf
	conout(cQry)
	TcQuery cQry New Alias "SZ7X"
	// TCSetField("SZ7X","C2_EMISSAO","D",/*nSize*/,/*nPrecision*/)
	DbSelectArea("SZ7X")
	DbGotop()
	_aStru := oGetQualidade:aHeader
	If  !SZ7X->(Eof())
		oGetQualidade:aCols := {}
		While !SZ7X->(Eof())
			If SZ7X->Z8_REAL < SZ7X->Z7_MIN .or. SZ7X->Z8_REAL > SZ7X->Z7_MAX
				cStatusCQ := "Troca de liga sugerida"
				oStatusCQ:nClrPane := RGB(255,44,44)
				oStatusCQ:nClrText := CLR_WHITE
			EndIf
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,SZ7X->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGetQualidade:aCols,_aLinha)
			SZ7X->(DbSkip())
		EndDo
	Else
		cStatusCQ:= "Especificacao ausente"
		oGetQualidade:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGetQualidade:aCols,_aLinha)
	EndIf
	SZ7X->(DbCloseArea())
	oGetQualidade:Refresh()
	oStatusCQ:Refresh()
Return
Static Function fUpdSD3()

	Local cQry := ""
	Local _aLinha := {}
	Local _x := 0

	// nLasIni     := 0
	nCargaTot   := 0
	nSucEstimada := 0
	nProdEst    := 0
	nEscEst     := 0
	cQry := "SELECT D3_COD,D3_TM,B1_DESC,D3_UM,D3_QUANT,D3_LOCAL,D3_TM,D3_USUARIO,D3_EMISSAO,D3_DOC,D3_NUMSEQ,B1_XRM " + _crlf
	cQry += "FROM "+RetSQLName("SD3")+" SD3 WITH (NOLOCK) " + _crlf
	cQry += "   INNER JOIN "+RetSQLName("SB1") +" SB1 WITH (NOLOCK) ON SB1.D_E_L_E_T_='' AND " + U_xFilJoin("SB1","D3_FILIAL") + " AND B1_COD=D3_COD  " + _crlf //AND B1_FILIAL=SUBSTRING(C2_FILIAL,1,2)
	cQry += "WHERE SD3.D_E_L_E_T_='' AND D3_FILIAL='"+cFilAnt+"' AND D3_OP='"+cOp+"' AND D3_ESTORNO<>'S' " + _crlf
	cQry += "AND D3_TM='501' " + _crlf
	cQry += "ORDER BY D3_NUMSEQ " + _crlf
	conout(cQry)
	TcQuery cQry New Alias "SD3X"
	TCSetField("SD3X","D3_EMISSAO","D",/*nSize*/,/*nPrecision*/)
	DbSelectArea("SD3X")
	DbGotop()
	_aStru := oGetSD3:aHeader
	If  !SD3X->(Eof())
		oGetSD3:aCols := {}
		While !SD3X->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,SD3X->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGetSD3:aCols,_aLinha)
			If cCodLastro == SD3X->D3_COD
				// nLasIni += SD3X->D3_QUANT
			Else
				nCargaTot += SD3X->D3_QUANT
			EndIf
			nProdEst += SD3X->(D3_QUANT*B1_XRM/100)
			nEscEst += SD3X->D3_QUANT*(1-SD3X->B1_XRM/100)
			SD3X->(DbSkip())
		EndDo
	Else
		oGetSD3:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGetSD3:aCols,_aLinha)
	EndIf
	SD3X->(DbCloseArea())
	oGetSD3:Refresh()
	oCargaTot:Refresh()
	oProdEst:Refresh()
	oEscEstimada:Refresh()
Return

Static Function fUpdPerdas()

	Local cQry := ""
	Local _aLinha := {}
	Local _x := 0
	nSucGerada   := 0
	nEscReal     := 0
	nPoPretoReal := 0
	nPoPretoEst  := 0
	cQry := "SELECT D3_COD,D3_TM,B1_DESC,D3_UM,D3_QUANT,D3_TM,D3_USUARIO,D3_EMISSAO,D3_DOC,D3_NUMSEQ,D3_XSEQVIN " + _crlf
	cQry += "FROM "+RetSQLName("SD3")+" SD3 WITH (NOLOCK) " + _crlf
	cQry += "   INNER JOIN "+RetSQLName("SB1") +" SB1 WITH (NOLOCK) ON SB1.D_E_L_E_T_='' AND " + U_xFilJoin("SB1","D3_FILIAL") + " AND B1_COD=D3_COD  " + _crlf //AND B1_FILIAL=SUBSTRING(C2_FILIAL,1,2)
	cQry += "WHERE SD3.D_E_L_E_T_='' AND D3_FILIAL='"+cFilAnt+"' AND D3_OP='"+cOp+"' AND D3_ESTORNO<>'S' " + _crlf
	cQry += "AND D3_TM='001' " + _crlf
	cQry += "ORDER BY D3_NUMSEQ " + _crlf
	conout(cQry)
	TcQuery cQry New Alias "SD3X"
	TCSetField("SD3X","D3_EMISSAO","D",/*nSize*/,/*nPrecision*/)
	DbSelectArea("SD3X")
	DbGotop()
	_aStru := oGetPerdas:aHeader
	If  !SD3X->(Eof())
		oGetPerdas:aCols := {}
		While !SD3X->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,SD3X->&(_cCpo))
			Next

			AADD(_aLinha,.F.)
			AADD(oGetPerdas:aCols,_aLinha)

			If SD3X->D3_COD $ cCodEscoria
				nEscReal += SD3X->D3_QUANT
			ElseIf SD3X->D3_COD $ cCodSucGera
				nSucGerada += SD3X->D3_QUANT
			Elseif SD3X->D3_COD $ cCodPoPreto
				nPoPretoReal += SD3X->D3_QUANT
				nPoPretoEst  += SD3X->D3_QUANT
			EndIf

			SD3X->(DbSkip())

		EndDo
	Else
		oGetPerdas:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGetPerdas:aCols,_aLinha)
	EndIf
	SD3X->(DbCloseArea())
	oGetPerdas:Refresh()
	oSucGerada:Refresh()
	oEscReal:Refresh()
	oPoPretoReal:Refresh()
	oPoPretoEst:Refresh()
Return


Static Function fUpdSh6Paradas()

	Local cQry := ""
	Local _aLinha := {}
	Local _x := 0
	cQry := "SELECT H6_RECURSO,H6_MOTIVO,H6_OPERADO,H6_OP,H6_DATAINI,H6_HORAINI,H6_DATAFIN,H6_HORAFIN,H6_TEMPO,H6_LOCAL,H6_IDENT,R_E_C_N_O_ XX_RECNO " + _crlf
	cQry += "FROM "+RetSQLName("SH6")+" SH6 WITH (NOLOCK) " + _crlf
	cQry += "WHERE SH6.D_E_L_E_T_='' AND H6_FILIAL='"+cFilAnt+"' AND H6_XOP='"+cOp+"'  " + _crlf
	cQry += "AND H6_TIPO='I' " + _crlf
	cQry += "ORDER BY H6_XOP " + _crlf
	conout(cQry)
	TcQuery cQry New Alias "SH6X"
	TCSetField("SH6X","H6_DATAINI","D",/*nSize*/,/*nPrecision*/)
	TCSetField("SH6X","H6_DATAFIN","D",/*nSize*/,/*nPrecision*/)
	DbSelectArea("SH6X")
	DbGotop()
	_aStru := oGetParadas:aHeader
	If  !SH6X->(Eof())
		oGetParadas:aCols := {}
		While !SH6X->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,SH6X->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGetParadas:aCols,_aLinha)
			SH6X->(DbSkip())
		EndDo
	Else
		oGetParadas:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := Alltrim(_aStru[_x,2])
			If _cCpo == "XX_RECNO"
				AADD(_aLinha,0)
			Else
				AADD(_aLinha,criavar(_cCpo))
			EndIf
		Next
		AADD(_aLinha,.F.)
		AADD(oGetParadas:aCols,_aLinha)
	EndIf
	SH6X->(DbCloseArea())
	oGetParadas:Refresh()
Return

Static Function fUpdEmpenos()

	Local cQry := ""
	Local _aLinha := {}
	Local _x := 0
	cQry := "SELECT ZH_SEQ,ZH_VALOR " + _crlf
	cQry += "FROM "+RetSQLName("SZH")+" SZH WITH (NOLOCK) " + _crlf
	cQry += "WHERE SZH.D_E_L_E_T_='' AND ZH_FILIAL='"+cFilAnt+"' AND ZH_OP='"+cOp+"'  " + _crlf
	cQry += "AND ZH_ENSAIO='EMPENO' " + _crlf
	cQry += "ORDER BY ZH_SEQ " + _crlf
	conout(cQry)
	TcQuery cQry New Alias "SZHX"
	// TCSetField("SZHX","H6_DATAINI","D",/*nSize*/,/*nPrecision*/)
	// TCSetField("SZHX","H6_DATAFIN","D",/*nSize*/,/*nPrecision*/)
	DbSelectArea("SZHX")
	DbGotop()
	_aStru := oGetEmpenos:aHeader
	If  !SZHX->(Eof())
		oGetEmpenos:aCols := {}
		While !SZHX->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,SZHX->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGetEmpenos:aCols,_aLinha)
			SZHX->(DbSkip())
		EndDo
	Else
		oGetEmpenos:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGetEmpenos:aCols,_aLinha)
	EndIf
	SZHX->(DbCloseArea())
	oGetEmpenos:Refresh()
Return

Static Function fUpdSh6()

	Local cQry := ""
	Local _aLinha := {}
	Local _x := 0
	nProdReal := 0
	cQry := "SELECT H6_RECURSO,H6_MOTIVO,H6_QTDPROD,H6_QTDPRO2,H6_OPERADO,H6_OP,H6_DATAINI,H6_HORAINI,H6_DATAFIN,H6_HORAFIN,H6_TEMPO,H6_LOCAL " + _crlf
	cQry += "FROM "+RetSQLName("SH6")+" SH6 WITH (NOLOCK) " + _crlf
	cQry += "WHERE SH6.D_E_L_E_T_='' AND H6_FILIAL='"+cFilAnt+"' AND H6_OP='"+cOp+"'  " + _crlf
	cQry += "AND H6_TIPO='P' " + _crlf
	cQry += "ORDER BY H6_OP " + _crlf
	conout(cQry)
	TcQuery cQry New Alias "SH6X"
	TCSetField("SH6X","H6_DATAINI","D",/*nSize*/,/*nPrecision*/)
	TCSetField("SH6X","H6_DATAFIN","D",/*nSize*/,/*nPrecision*/)
	DbSelectArea("SH6X")
	DbGotop()
	_aStru := oGetSH6:aHeader
	If  !SH6X->(Eof())
		oGetSH6:aCols := {}
		While !SH6X->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,SH6X->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGetSH6:aCols,_aLinha)

			nProdReal += SH6X->H6_QTDPROD
			SH6X->(DbSkip())
		EndDo
	Else
		oGetSH6:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGetSH6:aCols,_aLinha)
	EndIf
	SH6X->(DbCloseArea())
	oGetSH6:Refresh()
	oProdReal:Refresh()
Return

Static Function changeSC2()
	Local _x
	// Local cLigaASTM := ""
	For _x := 1 to len(oGetSC2:aCols)
		oGetSC2:aCols[_x,1] := ""
	Next
	oGetSC2:aCols[oGetSC2:nAt,1] := "==>"

	cOp         := GdFieldGet("C2_OP",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cProduto    := GdFieldGet("C2_PRODUTO",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cDescricao  := GdFieldGet("B1_DESC",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cRecurso    := GdFieldGet("C2_RECURSO",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cFusao      := GdFieldGet("C2_XFUSAO",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	nPecas      := GdFieldGet("C2_QUANT",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	// nQtdKg     := GdFieldGet("C2_QTSEGUM",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cLiga       := GdFieldGet("B1_XGRLIGA",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cLigaASTM   := GdFieldGet("B1_XGRLIGA",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cLiga       += GdFieldGet("B1_XVARIAN",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cVariante   := GdFieldGet("B1_XVARIAN",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	nBitola   := GdFieldGet("B1_XBITOLA",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	nCompriOp   := GdFieldGet("B1_XCOMPRI",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cOpDestino  := GdFieldGet("C2_XOPDEST",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)
	cSH1Destino := GdFieldGet("C2_XSH1DES",oGetSC2:nAt,,oGetSC2:aHeader,oGetSC2:aCols)

	nLasIni	 := 0
	DbSelectArea("SC2")
	DbSetOrder(1)
	If DbSeek(xFilial("SC2")+cOp)
		_lOpAberta := Empty(SC2->C2_DATRF)
		If SC2->(FieldPos("C2_XLASINI")) > 0 // campo pode nao existir no dicionario
			nLasIni	 := SC2->C2_XLASINI
		EndIf
	EndIf
	oLastroIni:Refresh()
	If !Empty(cRecurso)
		DbSelectArea("SH1")
		DbSetOrder(1)
		If DbSeek(xFilial("SH1")+cRecurso)
			cMotParada      := SH1->H1_XMOTPAR
			cDtIniParada    := SH1->H1_XDTPARA
			cHrIniParada    := SH1->H1_XHRPARA
			cCodLastro      := SH1->H1_XCODLAS
		EndIf
	EndIf
	oLiga:Refresh()
	oRecurso:Refresh()
	oFusao:Refresh()
	oProduto:Refresh()
	oDiametro:Refresh()
	oCompriOp:Refresh()
	oOp:Refresh()
	oFusao:Refresh()
	oGetSC2:Refresh()
	oPoPretoReal:Refresh()
	oPoPretoEst:Refresh()
	fUpdSD3()
	fUpdPerdas()
	cMotParada      := Space(10)
	cDtIniParada    := Stod('')
	cHrIniParada    := "  :  "
	cDtFimParada    := Stod('')
	cHrFimParada    := "  :  "

	DbSelectarea("SC2")
	DbSetOrder(1)
	DbSeek(xFilial("SC2")+cOp)
	dDtIniOP        := SC2->C2_XDINREA
	cHrIniOP        := SC2->C2_XHINREA
	dDtFinOP        := SC2->C2_XDFIREA
	cHrFinOP        := SC2->C2_XHFIREA
	nComprimento    := SC2->C2_XCOMREA
	nQtdProg        := SC2->C2_QTSEGUM
	nQtdPcs         := SC2->C2_XQTREAL
	nMoldes         := SC2->C2_XQTDMES
	nPcsPerda       := SC2->C2_XQTDPER
	oQtdProg:Refresh()
	If Substr(SC2->C2_LOCAL,1,1) == "L"
		cTipoOp := "T"
		nQtdKg  := SC2->C2_XQTREAL
		nQtdPcs := 0
	Else
		cTipoOp := ""
		If nBitola > 0
			nQtdKg := Round(nQtdPcs * nComprimento * _aFator[nBitola],2)
		Else
			nQtdKg := 0
		EndIf
	EndIf
	oPecas:Refresh()
	oQtdPcs:Refresh()
	oComprimento:Refresh()
	oQtdPcs:Refresh()
	oDtIniOP:Refresh()
	oHrIniOP:Refresh()
	oDtFinOP:Refresh()
	oHrFinOP:Refresh()
	oComprimento:Refresh()
	oQtdPcs:Refresh()
	oQtdKg:Refresh()
	oMoldes:Refresh()
	oPcsPerda:Refresh()


	oMotParada:Refresh()
	oDtIniParada:Refresh()
	oHrIniParada:Refresh()
	oDtFimParada:Refresh()
	oHrFimParada:Refresh()
	fUpdSh6()
	fUpdSh6Paradas()
	fUpdSZ8()
	fUpdEmpenos()
	oFolderApontamento:Refresh()
	oFolderCabecalho:Refresh()
	oWnd := GetWndDefault()
	if oWnd != Nil
		GetdRefresh()
	endif

	DbSelectArea("SZE")
	DbSetOrder(1)
	If DbSeek(xFilial("SZE")+cLigaASTM+cValToChar(nBitola)+cRecurso)
		nTempLib := SZE->ZE_TEMPLIB
		nTempMes := SZE->ZE_TEMPMES
		nTempAgu := SZE->ZE_TEMPAGU
		nVazArgo := SZE->ZE_VAZARGO
		nVazAgua := SZE->ZE_VAZAGUA
		nVelVaza := SZE->ZE_VELVAZA
		nVelRefi := SZE->ZE_VELREFI
	Else
		nTempLib := 0
		nTempMes := 0
		nTempAgu := 0
		nVazArgo := 0
		nVazAgua := 0
		nVelVaza := 0
		nVelRefi := 0
	EndIf
	oTempLib:Refresh()
	oTempMes:Refresh()
	oTempAgu:Refresh()
	oVazArgo:Refresh()
	oVazAgua:Refresh()
	oVelVaza:Refresh()
	oVelRefi:Refresh()

	cQry := "SELECT QP7_ENSAIO,QP1_DESCPO,QP7_NOMINA,QP7_LIC,QP7_LSC,ISNULL(ZH_VALOR,0) ZH_VALOR,ISNULL(ZH_SEQ,'') ZH_SEQ "
	cQry += "FROM QP7010 QP7 WITH (NOLOCK) "
	cQry += "   INNER JOIN QQC010 QQC WITH (NOLOCK) ON QQC.D_E_L_E_T_='' AND QQC_FILIAL=QP7_FILIAL AND QQC_GRUPO=QP7_GRUPO AND QQC_REVI=QP7_REVIGR AND QQC_GRLIGA='"+cLigaASTM+"' AND QQC_VARIAN='"+cVariante+"' AND QQC_BITOLA='"+cValToChar(nBitola)+"' AND QQC_FORNO='"+cRecurso+"' "
	cQry += "   INNER JOIN QP1010 QP1 WITH (NOLOCK) ON QP1.D_E_L_E_T_='' AND QP1_FILIAL=QP7_FILIAL AND QP1_ENSAIO=QP7_ENSAIO "
	cQry += "   LEFT JOIN SZH010 SZH WITH (NOLOCK) ON SZH.D_E_L_E_T_='' AND ZH_FILIAL='"+xFilial("SZH")+"' AND ZH_ENSAIO=QP7_ENSAIO AND ZH_OP='"+cOp+"' "
	cQry += "WHERE QP7.D_E_L_E_T_='' AND QP7_FILIAL='"+xFilial("QP7")+"' AND QP7_ENSAIO<>'EMPENO' "
	cQry += "ORDER BY QP7_SEQLAB "

	TcQuery cQry New Alias "QP7X"
	_aStru := oGetEnsaios:aHeader
	If  !QP7X->(Eof())
		oGetEnsaios:aCols := {}
		While !QP7X->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,QP7X->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGetEnsaios:aCols,_aLinha)
			QP7X->(DbSkip())
		EndDo
	Else
		_aLinha := {}
		oGetEnsaios:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGetEnsaios:aCols,_aLinha)
	EndIf
	QP7X->(DbCloseArea())
	oGetEnsaios:Refresh()
	calculaBalanco()
	oFolderApontamento:nOption := 1
	oBtnIniciar:Refresh()
	oBtnFinalizar:Refresh()
	oBtnCancelar:Refresh()
Return
//------------------------------------------------
Static Function fGetSD3()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := {"D3_COD","D3_TM","B1_DESC","D3_UM","D3_LOCAL","D3_QUANT","D3_USUARIO","D3_EMISSAO","D3_NUMSEQ"}
	Local aAlterFields := {}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetSD3 := MsNewGetDados():New( 060, 005, 150, 450, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolderApontamento:aDialogs[1], aHeaderEx, aColsEx)

Return

//------------------------------------------------
Static Function fGetSucata()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := {"D3_COD","D3_TM","B1_DESC","D3_UM","D3_QUANT","D3_USUARIO","D3_EMISSAO","D3_NUMSEQ","D3_XSEQVIN"}
	Local aAlterFields := {}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetPerdas := MsNewGetDados():New( 075, 005, 150, 400, /*GD_INSERT+GD_DELETE+GD_UPDATE*/, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolderApontamento:aDialogs[2], aHeaderEx, aColsEx)

Return

//------------------------------------------------
Static Function fGetOcorrencias()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := {"H6_OP","H6_MOTIVO","H6_DATAINI","H6_HORAINI","H6_DATAFIN","H6_HORAFIN","H6_TEMPO","H6_IDENT"}
	Local aAlterFields := {}


	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX
	aAdd(aHeaderEx, {"Recno",         "XX_RECNO",  "",  012,                      0,                        ".T.",              ".T.", "N", "",    ""} )
	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, 0)
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetParadas := MsNewGetDados():New( 085, 005, 150, 400, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolderApontamento:aDialogs[3], aHeaderEx, aColsEx)

Return

//------------------------------------------------
Static Function fGetProducao()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := {"H6_OP","H6_QTDPROD","H6_QTDPRO2","H6_DATAINI","H6_HORAINI","H6_DATAFIN","H6_HORAFIN","H6_TEMPO","H6_LOCAL"}
	Local aAlterFields := {}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetSH6 := MsNewGetDados():New( 060, 005, 150, 400, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolderApontamento:aDialogs[6], aHeaderEx, aColsEx)

Return

//------------------------------------------------
Static Function fGetQualidade()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := {"Z7_ENSAIO","Z7_NOMINAL","Z7_MIN","Z7_MAX","Z8_REAL","Z8_FUSAO","Z8_DTHR"}
	Local aAlterFields := {}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetQualidade := MsNewGetDados():New( 025, 005, 150, 250, /*GD_INSERT+GD_DELETE+GD_UPDATE*/, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolderApontamento:aDialogs[4], aHeaderEx, aColsEx)
	oGetQualidade:oBrowse:SetBlkBackColor({|| fCorQualidade(oGetQualidade:nAt)[1]})
	oGetQualidade:oBrowse:SetBlkColor({|| fCorQualidade(oGetQualidade:nAt)[2]})

Return

Static Function fCorQualidade(nLinha)

	Local nCorFundo, nCorTexto
	Local _nReal    := GdFieldGet("Z8_REAL",nLinha,,oGetQualidade:aHeader,oGetQualidade:aCols)
	// Local _nNominal := GdFieldGet("Z8_NOMINAL",nLinha,,oGetQualidade:aHeader,oGetQualidade:aCols)
	Local _nMin     := GdFieldGet("Z7_MIN",nLinha,,oGetQualidade:aHeader,oGetQualidade:aCols)
	Local _nMax     := GdFieldGet("Z7_MAX",nLinha,,oGetQualidade:aHeader,oGetQualidade:aCols)

	If _nReal < _nMin .or. _nReal > _nMax
		nCorFundo := RGB(255,44,44)
		nCorTexto := CLR_WHITE
	Else
		nCorFundo := RGB(144,232,144)
		nCorTexto := CLR_BLACK
	EndIf

Return{nCorFundo,nCorTexto}


Static Function fGetEmpenos()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := {"ZH_SEQ","ZH_VALOR"}
	Local aAlterFields := {}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetEmpenos := MsNewGetDados():New( 025, 005, 150, 201, /*GD_INSERT+*/GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolderApontamento:aDialogs[5], aHeaderEx, aColsEx)

Return

Static Function fGetVazamento()
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := {"QP7_ENSAIO","QP1_DESCPO","QP7_NOMINA","QP7_LIC","QP7_LSC","ZH_VALOR","ZH_SEQ"}
	Local aAlterFields := {"ZH_VALOR"}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetEnsaios := MsNewGetDados():New( 005, 005, 150, 400, /*GD_INSERT+GD_DELETE+*/GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "u_aSZH_V3()", "", "AllwaysTrue", oFolderApontamento:aDialogs[8], aHeaderEx, aColsEx)

Return

Static Function validaProdReq(cVar)

	If Empty(cVar)
		Return .T.
	EndIf

	DbSelectarea("SB1")
	DbSetOrder(1)
	If DbSeek(xFilial("SB1")+cVar)
		cDescProdReq        := SB1->B1_DESC
		cLocalConsumo       := __cLocal
		oLocalConsumo:Refresh()
		oDescReq:Refresh()
	Else
		MessageBox("Produto invalido!!","Validacao de produto requisitado",0)
		cLocalConsumo       := ""
		oLocalConsumo:Refresh()
		oProdReq:Setfocus()
		Return .F.
	EndIf

Return .T.

Static Function confirmarConsumo()

	Local _x

	If Empty(cFusao)
		MessageBox("Fusao nao iniciada!!!","Controle de fusao",0)
		Return
	EndIf

	If Empty(cProdReq)
		MessageBox("Informe um produto valido para efetuar o consumo!!!","Consumo",0)
		oProdReq:setFocus()
		Return
	EndIf

	_nD3_QUANT := 0

	For _x := 1 to Len(oGetSD3:aCols)
		_nD3_QUANT += GdFieldGet("D3_QUANT",_x,,oGetSD3:aHeader,oGetSD3:aCols)
	Next

	nCapacidade := _aCapacidades[aScan(_aCapacidades,{|x|x[1]==cRecurso}),2]

	If (_nD3_QUANT + nQtdConsumo) > nCapacidade
		FwalertInfo("Consumo superior a capacidade do forno!! "+_crlf+;
			"Informado : "+Transform(nQtdConsumo,"@E 999,999.99")+_crlf+;
			"Capacidade: "+Transform(nCapacidade,"@E 999,999.99")+_crlf+;
			"Disponivel: "+Transform(nCapacidade-_nD3_QUANT,"@E 999,999.99"),"Capacidade de carga excedida")
		Return
	EndIf

	If MessageBox("Confirma consumo do material e quantidade selecionada?","Confirmacao de consumo",4) == 6

		If MTA241(_cTmRE0,cProdReq,cLocalConsumo,nQtdConsumo,cOp,'','')

			//Regra para cálculo do Pó Preto
			If AllTrim(cRecurso) == "FORNOG"

				//_cNumSeq := SD3->D3_NUMSEQ //GdFieldGet("D3_NUMSEQ",oGetSD3:nAt,,oGetSD3:aHeader,oGetSD3:aCols)

				xCalcPoPreto(SD3->D3_NUMSEQ)

			Endif
			// ---

			cProdReq      := Space(15)
			cLocalConsumo := Space(2)
			nQtdConsumo   := 0

			MessageBox("Consumo realizado com sucesso!!!","Consumo",0)

			fUpdSD3()

		Endif

	Endif

	calculaBalanco()

Return

Static Function confirmarGeracao()
	If Empty(cFusao)
		MessageBox("Fusao nao iniciada!!!","Controle de fusao",0)
		Return
	EndIf
	If Empty(cCodSub)
		MessageBox("Informe um produto valido para efetuar a geracao!!!","Sucata gerada",0)
		oProdReq:setFocus()
		Return
	EndIf

	If lLingoteira .and. nTipoSucata == "2"
		If nAltBloco <= 0 .or. nAltBloco > nLingAltTot
			MessageBox("Informe a altura do bloco da lingoteira (maior que 0 e ate "+cValToChar(nLingAltTot)+" cm)!!!","Sucata gerada",0)
			oAltBloco:setFocus()
			Return
		EndIf
		nQtdeSub := fPesoLingoteira(nAltBloco)
		oQtdeSub:Refresh()
	EndIf

	If MessageBox("Confirma geracao do material e quantidade selecionada?"+IIf(lLingoteira .and. nTipoSucata == "2",CRLF+"Altura do bloco: "+AllTrim(Transform(nAltBloco,"@E 999.99"))+" cm"+CRLF+"Peso calculado: "+AllTrim(Transform(nQtdeSub,"@E 999,999.99"))+" kg",""),"Confirmacao de geracao",4) == 6
		DbSelectArea("SB1")
		DbSetOrder(1)
		If DbSeek(xFilial("SB1")+cCodSub)
			If MTA241(_cTmDE0,cCodSub,SB1->B1_LOCPAD,nQtdeSub,cOp,'','')
				nQtdeSub := 0
				nAltBloco := 0
				MessageBox("Geracao realizado com sucesso!!!","Sucata gerada",0)
				fUpdPerdas()
			EndIf
		EndIf
	EndIf
	calculaBalanco()
Return

// Função principal para gerar um movimento de estoque
Static Function MTA241(_cParTM,_cParProduto,_cParLocal,_nParQuantidade,_cOp,_cLoteRE,cSeqVinc)

	Local _aCab1    := {}       // Array para o cabeçalho do movimento
	Local _aItem    := {}       // Array para os itens do movimento
	Local _atotitem := {}    // Array para agrupar todos os itens
	Local cCodigoTM := _cParTM // Código do tipo de movimento (TM)
	Local cErro     := ""

	// Variáveis para controle de execução automática
	Private lMsHelpAuto := .T. // Se .T., exibe mensagens de help
	Private lMsErroAuto := .F. // Se .F., não exibe erros automáticos

	// Prepara o ambiente (empresa, filial e módulo)
	// Prepare Environment Empresa "T1" Filial "D MG 01" Modulo "EST"
	// Monta o cabeçalho do movimento
	// {"D3_DOC", NextNumero("SD3", 2, "D3_DOC", .T.), NIL},; // Número do documento (gerado automaticamente)
	dDatabase := dData

	_aCab1 := {;
		{"D3_DOC", NextNumero("SD3", 2, "D3_DOC", .T.), NIL},; // Número do documento (gerado automaticamente)
	{"D3_TM", cCodigoTM, NIL},;                            // Tipo de movimento
	{"D3_CC", "        ", NIL},;                           // Centro de custo (vazio)
	{"D3_EMISSAO", dData, NIL};                        // Data de emissão (data atual)
	}

	// Monta os itens do movimento
	DbSelectArea("SB1")
	SB1->(DbSetOrder(1))

	SB1->(DbSeek(xFilial("SB1")+_cParProduto))

	_aItem := {}

	AADD(_aItem,{"D3_COD", _cParProduto, NIL})   // Código do produto
	AADD(_aItem,{"D3_UM", SB1->B1_UM, NIL})       // Unidade de medida
	AADD(_aItem,{"D3_QUANT", _nParQuantidade, NIL})     // Quantidade do item (1.99)
	AADD(_aItem,{"D3_LOCAL", _cParLocal, NIL})     // Local de estoque
	AADD(_aItem,{"D3_OP", _cOp, NIL})        // Custo do item

	IF !Empty(_cLoteRE)
		AADD(_aItem,{"D3_LOTECTL", _cLoteRE, NIL})        // Custo do item
	EndIf

	If !Empty(cSeqVinc)
		aAdd(_aItem,{"D3_XSEQVIN", cSeqVinc, NIL})        //Vinculo de sequêncial
	Endif

	// Adiciona o item ao array de itens
	aAdd(_atotitem, _aItem)

	// Executa a rotina de inclusão de movimento (MATA241)
	// Certifique-se de que _aCab1 e _atotitem são arrays válidos
	MSExecAuto({|x, y, z| MATA241(x, y, z)}, _aCab1, _atotitem, 3)

	// Verifica se houve erro na execução automática
	If lMsErroAuto

		cErro := MostraErro('\dirdoc\','error.log')          // Exibe mensagem de erro

		Showlog("MATA241"+_crlf+cErro)
		DisarmTransaction()   // Desfaz a transação em caso de erro

		// Break                // Interrompe a execução
		Return(.F.)

	EndIf

Return(.T.)

Static Function gravarProducao()
	If Empty(cFusao)
		// MessageBox("Fusao nao iniciada!!!","Controle de fusao",0)
		Return
	EndIf
	If nMoldes < nQtdPcs
		FWAlertError("Numero de pecas invalido!!","Validacao de quantidade de pecas x moldes")
		Return
	EndIf
	If !Alltrim(ReadVar()) $ "cDtIniOP/cHrIniOP/dDtFinOP/cHrFinOP/nComprimento,nQtdPcs"

	EndIf
	nProdRejeitada := 0
	If cTipoOp != "T"
		If nBitola > 0
			nQtdKg := Round(nQtdPcs * nComprimento * _aFator[nBitola],2)
		Else
			nQtdKg := 0
		EndIf
		nPcsPerda := nMoldes - nQtdPcs
		nProdRejeitada := Round(nPcsPerda * nComprimento * _aFator[nBitola],2)
		oPcsPerda:Refresh()
	Else
		nQtdPcs := 0
	EndIf
	oQtdKg:Refresh()
	DbSelectArea("SC2")
	DbSetOrder(1)
	If DbSeek(xFilial("SC2")+cOp)
		Reclock("SC2",.F.)
		SC2->C2_XDINREA := dDtIniOP
		SC2->C2_XHINREA := cHrIniOP
		SC2->C2_XDFIREA := dDtFinOP
		SC2->C2_XHFIREA := cHrFinOP
		SC2->C2_XCOMREA := nComprimento
		If cTipoOp == "T"
			SC2->C2_XQTREAL := nQtdKg
		Else
			SC2->C2_XQTREAL := nQtdPcs
		EndIf
		SC2->C2_XQTDMES := nMoldes
		SC2->C2_XQTDPER := nPcsPerda
		SC2->C2_XSH1DES := cSH1Destino
		SC2->C2_XOPDEST := cOPDestino
		MsUnlock()
	EndIf
	calculaBalanco()

Return .t.



Static Function finalizarFusao()
	Local aVetor := {}
	Local _lRet := .T.
	Local nOpc   := 3 //Incluir
	Local nPerdaKg := 0
	Local oDlgFinalizacao
	Local oRnc
	Local oMultiGet
	Local cMultiGet := ""
	Local nProdCQ := "0"
	Private lMsErroAuto :=.F.
	Private lMsHelpAuto :=.T.
	If Empty(cFusao)
		MessageBox("Fusao nao iniciada!!!","Controle de fusao",0)
		Return
	EndIf
	If nLasFinRea <0
		MessageBox("Balanco de massa inferior a zero!!! Confira os apontamentos para prosseguir!!!","Balanco de Massa",0)
		Return
	EndIf

	if dDtIniOP < DATE()-7
		FwalertInfo("Data de producao nao pode ser menor que ontem!!!","Data de producao invalida")
		Return
	EndIf
	if dDtFinOP > DATE()
		FwalertInfo("Data de producao nao pode ser maior que hoje!!!","Data de producao invalida")
		Return
	EndIf
	If cHrFinOP > substr(time(),1,5) .and. dDtFinOP == DATE()
		FwalertInfo("Hora final nao pode ser maior que a hora atual!!!","Hora final invalida")
		Return
	EndIf
	If Empty(dDtIniOP)
		FWAlertWarning("Data de inicio nao informada!!","Finalizacao da fusao")
		Return
	EndIf
	If Empty(cHrIniOP)
		FWAlertWarning("Hora de inicio nao informada!!","Finalizacao da fusao")
		Return
	EndIf
	If Empty(cHrFinOP)
		FWAlertWarning("Hora de fim nao informada!!","Finalizacao da fusao")
		Return
	EndIf
	If Empty(dDtFinOP)
		FWAlertWarning("Data de fim nao informada!!","Finalizacao da fusao")
		Return
	EndIf

	If cStatusCQ == "Especificacao ausente" .and. !cTipoOp == "T"
		fwalertInfo("Especificacao de qualidade ausente para esta fusao!!!","Finalizacao da fusao")
		Return
	EndIf

	If cTipoOp == "T"
		If Empty(cSH1Destino)
			MessageBox("Destino do metal nao informado!!","Transferencia de metal",0)
			oSH1Destino:setFocus()
			Return
		EndIf
		If Empty(cOPDestino)
			MessageBox("OP destino do metal nao informado!!","Transferencia de metal",0)
			oOPDestino:setFocus()
			Return
		EndIf
		DbSelectArea("SH1")
		DbSetOrder(1)
		If DbSeek(xFilial("SH1")+cSH1Destino)
			DbSelectArea("SC2")
			DbSetOrder(1)
			If DbSeek(xFilial("SC2")+SH1->H1_XOPCORR)
				If !Empty(SC2->C2_DATRF)
					MessageBox("OP para o forno de destino indisponivel!!","Transferencia de metal",0)
					Return
				EndIf
			EndIf
		EndIf
		DbSelectArea("SC2")
		DbSetOrder(1)
		If DbSeek(xFilial("SC2")+cOp)
			nQtdKg := SC2->C2_XQTREAL
		EndIf
	Else
		If nQtdPcs > nMoldes
			FWAlertError("Numero de pecas boas nao pode ser maior que o numero de pecas da mesa")
			Return
		EndIf
		If nBitola > 0
			nQtdKg      := Round(nQtdPcs * nComprimento * _aFator[nBitola],2)
			nPerdaKg    := Round((nMoldes-nQtdPcs) * nComprimento * _aFator[nBitola],2)
		Else
			nQtdKg := 0
		EndIf
	EndIf
	// nLasFinRea -= nPerdaKg
	cMultiGet := "Producao (KGs): "+Transform(nQtdKG,"@E 999,999.99")+_crlf
	cMultiGet += "Producao (PCS): "+Transform(nQtdPcs,"@E 999,999.99")+_crlf
	cMultiGet += "Perda (KGs)   : "+Transform(nProdRejeitada,"@E 999,999.99")+_crlf
	cMultiGet += "Perda (PCS)   : "+Transform(nPcsPerda,"@E 999,999.99")+_crlf
	cMultiGet += "Liga      	: "+cLiga+_crlf
	cMultiGet += "Variante      : "+cVariante+_crlf
	cMultiGet += "Bitola        : "+cvaltochar(nBitola)+_crlf
	cMultiGet += "Comprimento   : "+Transform(nComprimento,"@E 999,999.99")+_crlf
	cMultiGet += "Lastro Final  : "+Transform(nLasFinRea,"@E 999,999.99")+_crlf
	_lRetFinalizacao := .F.
	_lExit := .F.

	If nQtdKG <= 0
		FWAlertInfo("Atencao!!! Quantidade produzida zero!!!","Confirme corretamente as quantidades")
	EndIf

	While !_lRetFinalizacao
		DEFINE MSDIALOG oDlgFinalizacao TITLE "Finalizacao de Fusao" FROM 000, 000  TO 400, 400 COLORS 0, 16777215 PIXEL

		@ 005, 005 SAY oSay25 PROMPT "Qualidade:" SIZE 060, 007 OF oDlgFinalizacao COLORS 0, 16777215 PIXEL
		@ 004, 050 MSCOMBOBOX oRnc VAR nProdCQ ITEMS {"0=Escolha a qualidade","1=Liberado","2=Bloqueado"} SIZE 072, 010 OF oDlgFinalizacao PIXEL COLORS 0, 16777215
		@ 020, 010 BUTTON oButton1 PROMPT "&Confirmar" SIZE 050, 012 OF oDlgFinalizacao PIXEL Action(_lRetFinalizacao:= .T.,oDlgFinalizacao:End())
		@ 020, 110 BUTTON oButton1 PROMPT "&Fechar" SIZE 050, 012 OF oDlgFinalizacao PIXEL Action(_lExit:= .T.,oDlgFinalizacao:End())

		@ 040, 005 SAY oSay25 PROMPT "Resumo da Fusao:" SIZE 060, 007 OF oDlgFinalizacao COLORS 0, 16777215 PIXEL
		@ 050, 005 GET oMultiGet VAR cMultiGet OF oDlgFinalizacao MULTILINE SIZE 080, 100 COLORS 0, 16777215 HSCROLL PIXEL READONLY

		ACTIVATE MSDIALOG oDlgFinalizacao CENTERED
		If _lExit
			Return
		EndIf

		If nProdCQ == "0"
			FwalertInfo("Informe a qualidade do material para prosseguir!!!","Escolha a qualidade")
			_lRetFinalizacao := .F.
			Loop
		EndIf
		If nProdCQ == "1" .and. cStatusCQ # "Aprovado" .and. cStatusCQ # "Especificacao ausente"
			FwalertInfo("Dados de qualidade estao reprovando o material!!! So pode ser produzido em qualidade","Escolha a qualidade")
			_lRetFinalizacao := .F.
			Loop
		EndIf
		If nProdCQ == "2" .and. nQtdPcs <= 0
			FwalertInfo("So pode ser colocado em qualidade quando nao for sucatado ou sucatado parcialmente!!!","Escolha a qualidade")
			_lRetFinalizacao := .F.
			Loop
		EndIf

		If !FWAlertYesNo("Confirma finalizacao da ordem de producao com as quantidades atuais? "+_crlf+"Qualidade: "+IIF(nProdCQ=="1","Liberado","Bloqueado"),"Finalizar Fusao")
			_lRetFinalizacao := .F.
		EndIf
	EndDo

	DbSelectArea("SH1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SH1")+cRecurso)
		MessageBox("Recurso nao localizado!!!","Recurso",0)
		Return
	EndIf


	Begin Transaction
		DbSelectArea("SC2")
		DbSetOrder(1)
		If DbSeek(xFilial("SC2")+cOp)
			If nQtdKG == 0 .and. nPerdaKg > 0
				Reclock("SC2",.F.)
				If Empty(SC2->C2_XCODORI)
					SC2->C2_XCODORI := SC2->C2_PRODUTO
				EndIf
				SC2->C2_PRODUTO := cProdSucatado
				MsUnlock()
				cProduto := cProdSucatado
			EndIf
			// dDatabase := dData

			//Cálculo do Tibal - Vinicius N. de Oliveira - 19/10/2026
			If !xCalcTibal(.T.)
				Return .F.
			EndIf

			DbSelectArea("SC2")
			SC2->(DbSetOrder(1))
			SC2->(DbSeek(xFilial("SC2")+cOp))

			aMATA650 := {}
			// aadd(aMATA650,{'C2_FILIAL' ,"01" ,NIL})
			aadd(aMATA650,{'C2_NUM' ,SUBSTR(cOp,1,6) ,NIL})
			aadd(aMATA650,{'C2_ITEM' ,"01" ,NIL})
			aadd(aMATA650,{'C2_SEQUEN' ,"002" ,NIL})
			aadd(aMATA650,{'C2_PRODUTO' ,SC2->C2_PRODUTO ,NIL})
			aadd(aMATA650,{'C2_LOCAL'   ,SC2->C2_LOCAL ,NIL})
			// aadd(aMATA650,{'C2_ROTEIRO' ,SC2->C2_ROTEIRO ,NIL})
			aadd(aMATA650,{'C2_QUANT'   ,nQtdKg ,NIL})
			aadd(aMATA650,{'C2_QTSEGUM' ,nQtdPcs ,NIL})
			aadd(aMATA650,{'C2_DATPRI'  ,ddatabase ,NIL})
			aadd(aMATA650,{'C2_DATPRF'  ,ddatabase ,NIL})
			aadd(aMATA650,{'C2_BATCH'   ,'S' ,NIL})
			aadd(aMATA650,{'C2_RECURSO' ,cRecurso ,NIL})
			aadd(aMATA650,{'AUTEXPLODE' ,"N" ,NIL})

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se alteracao ou exclusao, deve-se posicionar no registro ³
			//³ da SC2 antes de executar a rotina automatica ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lMsErroAuto := .F.
			msExecAuto({|x,Y| Mata650(x,Y)},aMata650,nOpc)
			If lMsErroAuto
				cError := MostraErro("/dirdoc", "mata650_error.log") // ARMAZENA A MENSAGEM DE ERRO
				MessageBox(cError,"Erro ao gerar op",16)
				DisarmTransaction()
				Return .F.
			Else
				_cOpVaza := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
			EndIf
			_cOpMetal	:= cOp
			_nQtdMetal 	:= nEntTotal-nLasIni-(nSucGerada+nEscReal+nProdRejeitada+nPoPretoReal)
			DbSelectArea("SC2");DbSetOrder(1)
			If DbSeek(xFilial("SC2")+_cOpMetal)
				Reclock("SC2",.F.)
				SC2->C2_PRODUTO := SH1->H1_XCODLAS
				SC2->C2_LOCAL   := SH1->H1_XLOCLAS
				SC2->C2_QUANT	:= _nQtdMetal
				MsUnlock()

				DbSelectArea("SG2");DbSetOrder(1)
				If !DbSeek(xFilial("SG2")+SC2->C2_PRODUTO+"01")
					Reclock("SG2",.T.)
					SG2->G2_FILIAL := xFilial("SG2")
					SG2->G2_PRODUTO := SC2->C2_PRODUTO
					SG2->G2_CODIGO  := "01"
					SG2->G2_OPERAC  := cOperacao
					SG2->G2_TEMPAD  := 1
					SG2->G2_LOTEPAD := 1
					SG2->G2_OPE_OBR := "S"
					SG2->G2_LAU_OBR := "S"
					MsUnlock()
				Else
					cOperacao := SG2->G2_OPERAC
				EndIf

				If nPerdaKg >0
					DbSelectArea("SB1");DbSetOrder(1)
					If DbSeek(xFilial("SB1")+cCodSucGera)
						If !MTA241(_cTmDE0,cCodSucGera,SB1->B1_LOCPAD,nPerdaKg,_cOpMetal,'','')
							DisarmTransaction()
							_lRet := .F.
						EndIf
					EndIf
				EndIf

				aVetor := {}
				AADD(aVetor,{"H6_OP"      ,_cOpMetal         ,NIL})
				AADD(aVetor,{"H6_PRODUTO" ,SC2->C2_PRODUTO        ,NIL})
				AADD(aVetor,{"H6_RECURSO" ,cRecurso                     ,NIL})
				AADD(aVetor,{"H6_OPERAC"  ,cOperacao                    ,NIL})
				AADD(aVetor,{"H6_DTAPONT" ,dData                    ,NIL})
				AADD(aVetor,{"H6_DATAINI" ,dDtIniOP                    ,NIL})
				AADD(aVetor,{"H6_HORAINI" ,cHrIniOP                  ,NIL})
				AADD(aVetor,{"H6_DATAFIN" ,dDtFinOP                    ,NIL})
				AADD(aVetor,{"H6_HORAFIN" ,cHrFinOP                  ,NIL})
				AADD(aVetor,{"H6_PT"      ,'T'                      ,NIL})
				AADD(aVetor,{"H6_LOCAL"   ,SC2->C2_LOCAL             ,NIL})
				// AADD(aVetor,{"H6_LOTECTL" ,cFusao                     ,NIL})
				// AADD(aVetor,{"H6_DTVALID" ,STOD('20491231')                     ,NIL})
				AADD(aVetor,{"H6_QTDPROD" ,_nQtdMetal                   ,NIL})
				AADD(aVetor,{"H6_QTDPERD" ,0                   ,NIL})
				AADD(aVetor,{"H6_QTDPRO2" ,0                  ,NIL})
				AADD(aVetor,{"H6_OPERADO" ,cUsuario             ,NIL})
				cLocalDestino := SC2->C2_LOCAL
				MSExecAuto({|x| mata681(x)},aVetor, nOpc)
				//Producao op banho metalico
				If lMsErroAuto
					cError := MostraErro("/dirdoc", "error.log") // ARMAZENA A MENSAGEM DE ERRO
					MessageBox(cError,"Erro producao",16)
					DisarmTransaction()
					Return .F.
				EndIf

			EndIf
			DbSelectArea("SC2");DbSetOrder(1)
			If DbSeek(xFilial("SC2")+_cOpVaza)
				nQtdPerda := 0
				If nQtdKg < SC2->C2_QUANT
					nQtdPerda := SC2->C2_QUANT - nQtdKg
				EndIf
				If !MTA241(_cTmRE0,SH1->H1_XCODLAS,SH1->H1_XLOCLAS,nQtdKg+nPerdaKg,_cOpVaza,'','')
					DisarmTransaction()
					_lRet := .F.
				EndIf
				DbSelectArea("SG2");DbSetOrder(1)
				If !DbSeek(xFilial("SG2")+cProduto+"01")
					Reclock("SG2",.T.)
					SG2->G2_FILIAL := xFilial("SG2")
					SG2->G2_PRODUTO := cProduto
					SG2->G2_CODIGO  := "01"
					SG2->G2_OPERAC  := cOperacao
					SG2->G2_TEMPAD  := 1
					SG2->G2_LOTEPAD := 1
					SG2->G2_OPE_OBR := "S"
					SG2->G2_LAU_OBR := "S"
					MsUnlock()
				Else
					cOperacao := SG2->G2_OPERAC
				EndIf
				DbSelectArea("SB1");DbSetOrder(1)
				DbSeek(xFilial("SB1")+cProduto)
				// If nLasFinRea >0
				// 	If !MTA241(_cTmDE0,SH1->H1_XCODLAS,SH1->H1_XLOCLAS,nLasFinRea,cOp,'','')
				// 		DisarmTransaction()
				// 		_lRet := .F.
				// 	EndIf
				// EndIf
				If nPerdaKg >0 .and. nQtdKG > 0
					DbSelectArea("SB1")
					DbSetOrder(1)
					If DbSeek(xFilial("SB1")+cCodSucGera)
						If !MTA241(_cTmDE0,cCodSucGera,SB1->B1_LOCPAD,nPerdaKg,_cOpVaza,'','')
							DisarmTransaction()
							_lRet := .F.
						EndIf
					EndIf
				EndIf

				If nQtdKG > 0
					Reclock("SC2",.F.)
					SC2->C2_QUANT   := nQtdKg
					MsUnlock()
				Else
					Reclock("SC2",.F.)
					SC2->C2_QUANT   := nPerdaKg
					MsUnlock()
				EndIf
				dDatabase := dData
				aVetor := {}
				AADD(aVetor,{"H6_OP"      ,_cOpVaza         ,NIL})
				AADD(aVetor,{"H6_PRODUTO" ,cProduto        ,NIL})
				AADD(aVetor,{"H6_RECURSO" ,cRecurso                     ,NIL})
				AADD(aVetor,{"H6_OPERAC"  ,cOperacao                    ,NIL})
				AADD(aVetor,{"H6_DTAPONT" ,dData                    ,NIL})
				AADD(aVetor,{"H6_DATAINI" ,dDtIniOP                    ,NIL})
				AADD(aVetor,{"H6_HORAINI" ,cHrIniOP                  ,NIL})
				AADD(aVetor,{"H6_DATAFIN" ,dDtFinOP                    ,NIL})
				AADD(aVetor,{"H6_HORAFIN" ,cHrFinOP                  ,NIL})
				AADD(aVetor,{"H6_PT"      ,'T'                      ,NIL})
				AADD(aVetor,{"H6_LOCAL"   ,SC2->C2_LOCAL             ,NIL})
				AADD(aVetor,{"H6_LOTECTL" ,cFusao                     ,NIL})
				AADD(aVetor,{"H6_DTVALID" ,STOD('20491231')                     ,NIL})
				If cTipoOp == "T"
					AADD(aVetor,{"H6_QTDPROD" ,nQtdKg                   ,NIL})
				Else
					If nQtdPcs > 0
						AADD(aVetor,{"H6_QTDPROD" ,nQtdKg                   ,NIL})
						AADD(aVetor,{"H6_QTDPERD" ,nQtdPerda                   ,NIL})
						AADD(aVetor,{"H6_QTDPRO2" ,nQtdPcs                  ,NIL})
					Else
						AADD(aVetor,{"H6_QTDPROD" ,nQtdKg                   ,NIL})
					EndIf
					AADD(aVetor,{"H6_XCOMPRI" ,nComprimento             ,NIL})
				EndIf
				AADD(aVetor,{"H6_OPERADO" ,cUsuario             ,NIL})
				cLocalDestino := SC2->C2_LOCAL
				MSExecAuto({|x| mata681(x)},aVetor, nOpc)

				If lMsErroAuto
					If (!IsBlind())
						// MostraErro()
					Else // EM ESTADO DE JOB
					ENDIF
					cError := MostraErro("/dirdoc", "error.log") // ARMAZENA A MENSAGEM DE ERRO
					MessageBox(cError,"Erro producao",16)
					DisarmTransaction()
					_lRet := .F.
				Else
					cDtHrAmostra := GdFieldGet("Z8_DTHR",1,,oGetQualidade:aHeader,oGetQualidade:aCols)
					DbSelectArea("SZ8")
					DbSetOrder(2)
					If DbSeek(xFilial("SZ8")+cDtHrAmostra)
						While !Eof() .and. SZ8->Z8_DTHR == cDtHrAmostra
							Reclock("SZ8",.F.)
							SZ8->Z8_FINAL := "S"
							MsUnlock()
							SZ8->(DbSkip())
						EndDo
					EndIf
					DbSelectArea("SH1")
					DbSetOrder(1)
					DbSeek(xFilial("SH1")+cRecurso)
					Reclock("SH1",.f.)
					SH1->H1_XOPCORR  := ""
					MsUnlock()
					If cTipoOp == "T"
						//Destino
						If .F.
							DbSelectArea("SC2")
							DbSetOrder(1)
							If DbSeek(xFilial("SC2")+cOPDestino)
								Reclock("SC2",.F.)
								If SC2->(FieldPos("C2_XLASINI")) > 0
									SC2->C2_XLASINI += nQtdKg
								EndIf
								MsUnlock()
							EndIf
						Else
							If !MTA241(_cTmRE0,cProduto,cLocalDestino,nQtdKg,cOpDestino,cFusao,'')
								MessageBox("Erro ao apontar consumo no forno de destino!!!","Apontamento de producao",2)
								DisarmTransaction()
								_lRet := .F.
							EndIf
						EndIf
					EndIf
					If nProdCQ == "2" .and. nQtdPcs > 0
						cDocSDD := GetSXENum("SDD","DD_DOC")
						aVetor := {}
						AADD(aVetor, {"DD_DOC"      , cDocSDD, Nil})
						AADD(aVetor, {"DD_PRODUTO"  , cProduto, Nil})
						AADD(aVetor, {"DD_LOCAL"    , SC2->C2_LOCAL, Nil})
						AADD(aVetor, {"DD_LOTECTL"  , Padr(cFusao,Tamsx3("DD_LOTECTL")[1]), Nil})
						AADD(aVetor, {"DD_QUANT"    , nQtdKg, Nil})
						AADD(aVetor, {"DD_QTSEGUM"  , nQtdPcs, Nil})
						AADD(aVetor, {"DD_MOTIVO"   , "IN", Nil})

						lMsErroAuto := .F.
						dDataBase := dData
						MSExecAuto({|x,y| Mata275(x,y)},aVetor,3)

						If lMsErroAuto
							cMsg := "Erro ao bloquear o estoque! " + IIf(nOpc == 4, "Alteração","Separação") + " cancelada."
							DisarmTransaction()
							Showlog("MATA275"+_crlf+ MostraErro("/dirdoc", "error.log"))
							_lRet := .F.
						Else
							ConfirmSx8()
						EndIf
					EndIf
					If _lRet
						fUpdSC2()
						fUpdSh6()
						fUpdSH1()
						fwAlertSuccess("Apontamento realizado com sucesso!!!","Apontamento de producao")
					EndIf
				EndIf
			EndIf
		EndIf
	End Transaction
Return _lRet

Static Function iniciarParada()
	If Empty(cFusao)
		MessageBox("Fusao nao iniciada!!!","Controle de fusao",0)
		Return
	EndIf

	DbSelectArea("SH1")
	DbSetOrder(1)
	If DbSeek(xFilial("SH1")+cRecurso)
		If SH1->H1_XSTATUS # "3"
			Reclock("SH1",.F.)
			SH1->H1_XMOTPAR     := cMotParada
			SH1->H1_XDTPARA     := dDtIniParada
			SH1->H1_XHRPARA     := cHrIniParada
			SH1->H1_XSTATUS     := '3'
			MsUnlock()
		Else
			MessageBox("O equipamento ja se encontra com status de parada. Pode apenas ser finalizada a parada ja iniciada","Controle de parada",16)
		EndIf
	EndIf

Return

Static Function finalizarParada()

	Local aVetor := {}
	Local nOpc   := 3 //Incluir
	Private lMsErroAuto :=.F.
	Private lMsHelpAuto :=.T.


	aVetor := {;
		{"H6_OP"      ,cOp                     ,NIL},;
		{"H6_XOP"     ,cOp                     ,NIL},;
		{"H6_RECURSO" ,cRecurso                     ,NIL},;
		{"H6_MOTIVO"  ,cMotParada                     ,NIL},;
		{"H6_OPERAC"  ,"01"                     ,NIL},;
		{"H6_DTAPONT" ,dData                    ,NIL},;
		{"H6_DATAINI" ,dDtIniParada                    ,NIL},;
		{"H6_HORAINI" ,cHrIniParada                  ,NIL},;
		{"H6_DATAFIN" ,dDtFimParada                    ,NIL},;
		{"H6_HORAFIN" ,cHrFimParada                  ,NIL},;
		{"H6_OPERADO" ,cUsuario             ,NIL}}
	dDatabase := dData

	MSExecAuto({|x| mata682(x)},aVetor, nOpc)

	If lMsErroAuto
		If (!IsBlind())
			// MostraErro()
		Else // EM ESTADO DE JOB
		ENDIF
		cError := MostraErro("/dirdoc", "error.log") // ARMAZENA A MENSAGEM DE ERRO
		MessageBox(cError,"Erro producao",16)
		return .f.
	Else
		DbSelectArea("SH1")
		DbSetOrder(1)
		If DbSeek(xFilial("SH1")+cRecurso)
			Reclock("SH1",.F.)
			SH1->H1_XMOTPAR     := ""
			SH1->H1_XDTPARA     := Stod('')
			SH1->H1_XHRPARA     := ""
			SH1->H1_XSTATUS     := '2'
			MsUnlock()
		EndIf
		MessageBox("Apontamento realizado com sucesso!!!","Apontamento de parada",2)
		ConOut(Repl("-", 80))
		ConOut(PadC("Teste MATA682 finalizado com sucesso!", 80))
		ConOut(PadC("Fim: " + Time(), 80))
		ConOut(Repl("-", 80))
		changeSC2()
		fUpdSh6Paradas()
	EndIf
Return .T.

Static Function excluirParada()
	Local _nRecno := GdFieldGet("XX_RECNO",oGetParadas:nAt,,oGetParadas:aHeader,oGetParadas:aCols)

	DbSelectArea("SH6")
	DbGoto(_nRecno)
	If !SH6->(Eof())
		If !FWAlertYesNo("Confirma exclusao da parada selecionada?","Exclusao de parada")
			Return
		EndIf
		Reclock("SH6",.F.)
		DbDelete()
		MsUnlock()
		changeSC2()
	EndIf

Return

Static Function iniciarFusao()

	DbSelectArea("SC2")
	DbSetOrder(1)

	If DbSeek(xFilial("SC2")+cOp)
		If !Empty(SC2->C2_DATRF)
			MessageBox("Esta op ja se encontra encerrada!!! Selecione outra","Inicio de fusao",16)
			Return
		EndIf
		If !Empty(SC2->C2_XFUSAO)
			MessageBox("Fusao ja iniciada para essa OP!!!","Inicio de fusao",16)
			Return
		EndIf
		If Empty(cRecurso)
			MessageBox("Informe o forno para iniciar a fusao para op selecionada!!!","Inicio de fusao",16)
			Return
		EndIf
		DbSelectArea("SH1")
		DbSetOrder(1)
		If DbSeek(xFilial("SH1")+cRecurso)
			// If !Empty(SH1->H1_XFUSAO)
			//     MessageBox("Fusao "+SH1->H1_XFUSAO + " ja iniciada no forno selecionado!!","Inicio de fusao",16)
			//     Return
			// EndIf
			If Empty(SH1->H1_XLOCLAS)
				MessageBox("Armazem de lastro nao definido no cadastro de recursos!!","Armazem de lastro",16)
				Return
			EndIf
			If Empty(SH1->H1_XCODLAS)
				MessageBox("Codigo de produto do lastro nao definido no cadastro de recursos!!","Produto lastro",16)
				Return
			EndIf
			If Empty(SH1->H1_XFUSAO)
				MessageBox("Sequencia de fusao nao definida para o recurso selecionado!!","Sequencia de fusao",16)
				Return
			EndIf
			If !Empty(SH1->H1_XOPCORR)
				If !MessageBox("Forno ocupado com outra fusao!! Deseja continuar?","Inicio de fusao",4) == 6
					Return
				EndIf
			EndIf
			DbSelectArea("SB2")
			DbSetOrder(1)
			If DbSeek(xFilial("SB2")+(SH1->(H1_XCODLAS+H1_XLOCLAS)))
				If !MessageBox("Confirma inicio da fusao com lastro inicial de "+Transform(SB2->B2_QATU,"@E 999,999.99")+"?","Inicio de fusao",4) == 6
					Return
				EndIf
			Else
				If !MessageBox("Confirma inicio da fusao com lastro inicial 0?","Inicio de fusao",4) == 6
					Return
				EndIf
			EndIf
			If !Empty(SH1->H1_XOPCORR)
				FwAlertError("Recurso com OP vinculada!!!","Inicio de fusao!!")
				Return
			EndIf
			If !Empty(SC2->C2_RECURSO) .and. SC2->C2_RECURSO # cRecurso
				If !FWAlertYesNo("OP com recurso ja atribuido!!! Deseja substituir?","Inicio de fusao!!")
					Return
				EndIf
			EndIf
			Begin Transaction
				cFusao := SH1->H1_XFUSAO
				Reclock("SH1",.F.)
				SH1->H1_XFUSAO  := Substr(cFusao,1,1)+StrZero(Val(Substr(cFusao,2,4))+1,4)
				SH1->H1_XOPCORR := cOp
				MsUnlock()
				cFusao := SH1->H1_XFUSAO

				Reclock("SC2",.F.)
				SC2->C2_RECURSO := cRecurso
				SC2->C2_XFUSAO  := cFusao
				If SB2->B2_QATU > 0 .and. SC2->(FieldPos("C2_XLASINI")) > 0
					SC2->C2_XLASINI := SB2->B2_QATU
				EndIf
				MsUnlock()
				Reclock("SH1",.F.)
				MsUnlock()
				// If SB2->B2_QATU > 0
				// If MTA241("501",SH1->H1_XCODLAS,SH1->H1_XLOCLAS,SB2->B2_QATU,cOp,'','')

				// EndIf
				// EndIf
			End Transaction
		Else
			oRecurso:SetFocus()
			Return
		EndIf
	EndIf

	fUpdSC2()
	changeSC2()
	fUpdSH1()
Return

Static Function estornarSD3(_cOperacao,_cParTM,cSeqVinc)

	Local cQry      := ""
	Local _aCab1    := {}
	Local _aItem    := {}
	Local _atotitem := {}
	Local _cNumSeq  := ""
	Local nV        := 0
	Local _x        := 0

	Private lMsHelpAuto := .T. // se .T. direciona as mensagens de help
	Private lMsErroAuto := .F. //necessario a criacao

	If _cOperacao == "Consumo"

		If Alltrim(GdFieldGet("D3_COD",oGetSD3:nAt,,oGetSD3:aHeader,oGetSD3:aCols)) == "4000008"
			fwAlertInfo("Lastro nao pode ser excluido!!!","Exclusao de movimento")
			Return
		EndIf

		_cNumSeq := GdFieldGet("D3_NUMSEQ",oGetSD3:nAt,,oGetSD3:aHeader,oGetSD3:aCols)

		If !FWAlertYesNo("Confirma o estorno do consumo selecionado? "+_cNumSeq,"Estorno de consumo")
			Return
		EndIf

	ElseIf _cOperacao == "Geracao"

		If AllTrim(GdFieldGet("D3_COD",oGetPerdas:nAt,,oGetPerdas:aHeader,oGetPerdas:aCols)) == "4000452" .And. Empty(cSeqVinc)
			FwAlertInfo("Pó Preto nao pode ser excluido!!!","Exclusao de movimento")
			Return
		Endif

		If Empty(cSeqVinc)
			_cNumSeq := GdFieldGet("D3_NUMSEQ",oGetPerdas:nAt,,oGetPerdas:aHeader,oGetPerdas:aCols)
		Else
			_cNumSeq := cSeqVinc
		Endif

		If Empty(cSeqVinc)

			If !FWAlertYesNo("Confirma o estorno da sucata gerada? "+_cNumSeq,"Estorno de geracao")
				Return
			EndIf

		Endif

	ElseIf _cOperacao == "Total"

		For _x := 1 to len(oGetSD3:aCols)

			If Substr(GdFieldGet("D3_LOCAL",_x,,oGetSD3:aHeader,oGetSD3:aCols),1,1) == "L"
				FwalertInfo("Esta ordem recebeu transferencia de metal e nao pode ser cancelada!!!","Ordem com metal de transferencia")
				Return
			EndIf

		Next

		If !FWAlertYesNo("Confirma o cancelamento do inicio da fusao? todos os movimentos ja realizados serao estornados!!!","Cancelamento de Inicio")
			Return
		EndIf

	Else
		FWAlertError("Opcao nao tratada!!","Cancelar inicio de fusao")
		Return
	EndIf

	Begin Transaction

		cQry := "SELECT D3_FILIAL,D3_TM,D3_DOC,D3_LOCAL,D3_UM,D3_QUANT,D3_LOTECTL,D3_IDENT,D3_NUMSEQ,R_E_C_N_O_ RECNOSD3 "
		cQry += "FROM "+RetSqlName("SD3")+" SD3 WITH (NOLOCK) "
		cQry += "WHERE SD3.D_E_L_E_T_='' AND D3_FILIAL='"+cFilAnt+"' AND D3_OP='"+cOp+"' AND D3_ESTORNO<>'S' AND D3_TM IN ('501','001') "

		If !Empty(_cNumSeq)
			cQry += "AND D3_NUMSEQ='"+_cNumSeq+"' "
		EndIf

		If !Empty(_cParTM)
			cQry += "AND D3_TM='"+_cParTM+"' "
		EndIf

		cQry += "ORDER BY D3_DOC"

		TcQuery cQry New Alias "SD3X"

		TCSetField("SD3X","D3_EMISSAO","D")

		DbSelectArea("SD3X")
		SD3X->(DbGotop())

		While !SD3X->(Eof())

			_atotitem   := {}

			DbSelectArea("SD3")
			SD3->(DbGoto(SD3X->RECNOSD3))

			_aCab1 := { {"D3_TM"      ,SD3->D3_TM        , Nil},;
				{"D3_EMISSAO" ,SD3->D3_EMISSAO   , Nil}}

			_aItem := { {"D3_COD"     ,SD3->D3_COD        , Nil},;
				{"D3_UM"      ,SD3->D3_UM         , Nil},;
				{"D3_QUANT"   ,SD3->D3_QUANT      , Nil},;
				{"D3_LOCAL"   ,SD3->D3_LOCAL      , Nil},;
				{"D3_LOTECTL" ,SD3->D3_LOTECTL    , Nil}}

			aadd(_atotitem,_aitem)

			Pergunte(Padr("MTA240",10),.F.)

			MV_PAR01 := "2"
			MV_PAR02 := "2"
			MV_PAR03 := "2"
			MV_PAR04 := "2"

			MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,6) //ESTORNO

			If lMsErroAuto

				cErro := MostraErro('\dirdoc\','error.log')          // Exibe mensagem de erro

				Showlog("MATA241"+_crlf+SD3->D3_COD+_crlf+cErro)

				SD3X->(DbCloseArea())

				DisarmTransaction()

				Return(.F.)

			Endif

			SD3X->(DbSkip())

		EndDo

		SD3X->(DbCloseArea())

		If Empty(_cOperacao)

			DbSelectArea("SC2")
			SC2->(DbSetOrder(1))

			If SC2->(DbSeek(xFilial("SC2")+cOp))

				DbSelectArea("SH1")
				SH1->(DbSetOrder(1))

				If DbSeek(xFilial("SH1")+cRecurso)
					Reclock("SH1",.F.)
					SH1->H1_XOPCORR := ""
					SH1->(MsUnlock())
				Endif

				Reclock("SC2",.F.)
				SC2->C2_XFUSAO  := ""
				SC2->C2_XQTREAL := 0
				SC2->(MsUnlock())

			Endif

		Endif

	End Transaction

	If _cOperacao == "Consumo"

		//Regra para estorno do Pó Preto Vinculado ao Idex
		If AllTrim(GdFieldGet("D3_COD",oGetSD3:nAt,,oGetSD3:aHeader,oGetSD3:aCols)) == "4000472"

			For nV := 1 To Len(oGetPerdas:aCols)

				If AllTrim(oGetPerdas:aCols[nV][9]) == AllTrim(_cNumSeq)
					estornarSD3("Geracao","001",AllTrim(oGetPerdas:aCols[nV][8]))
					oGetPerdas:Refresh()
					Exit
				Endif

			Next nV

		Endif
		// ---

		FWAlertInfo("Estorno de consumo realizado com sucesso!!!","Aviso")

	ElseIf _cOperacao == "Geracao"

		FWAlertInfo("Estorno de geracao realizado com sucesso!!!","Aviso")

	Else

		FWAlertInfo("Cancelamento de fusao realizado com sucesso!!!","Aviso")

	Endif

	fUpdSC2()
	changeSC2()

Return

Static Function removerOp()
	Local _lRet     := .F.
	Local _lExit    := .F.
	Local _cJustif := Space(50)
	Local oGetJustificativa
	Private oDlgCancel
	DbSelectArea("SC2")
	DbSetOrder(1)
	If DbSeek(xFilial("SC2")+cOp)
		If !Empty(SC2->C2_DATRF)
			FwalertInfo("Esta op ja se encontra encerrada!!! Selecione outra","Inicio de fusao")
			Return
		EndIf
		If !Empty(SC2->C2_XFUSAO)
			FwalertInfo("Fusao ja iniciada para essa OP!!! Cancele o inicio para prosseguir","Fusao em andamento")
			Return
		EndIf
		While !_lRet
			DEFINE MSDIALOG oDlgCancel TITLE "Remover ordem de producao" FROM 000, 000  TO 100, 400 COLORS 0, 16777215 PIXEL

			@ 010, 005 SAY oSay25 PROMPT "Justificativa:" SIZE 060, 007 OF oDlgCancel COLORS 0, 16777215 PIXEL
			@ 009, 065 MSGET oGetJustificativa VAR _cJustif SIZE 080, 010 OF oDlgCancel COLORS 0, 16777215 PIXEL
			@ 025, 010 BUTTON oButton1 PROMPT "&Remover" SIZE 050, 012 OF oDlgCancel PIXEL Action(_lRet:= .T.,oDlgCancel:End())
			@ 025, 110 BUTTON oButton1 PROMPT "&Cancelar" SIZE 050, 012 OF oDlgCancel PIXEL Action(_lExit:= .T.,oDlgCancel:End())

			ACTIVATE MSDIALOG oDlgCancel CENTERED
			IF _lExit
				Return
			EndIf
			If len(Alltrim(_cJustif))<10
				FwalertInfo("Informe uma justificativa valida com no minimo 5 caracteres!!!","Justificativa nao informada")
				_lRet := .F.
				Loop
			EndIf
			If !FWAlertYesNo("Confirma remocao da op com a justificava informada?","Remocao de OP")
				_lRet := .F.
			EndIf
		EndDo
		If _lRet := .T.
			Reclock("SC2",.F.)
			SC2->C2_DATRF := Date()
			SC2->C2_XJUSTIF := _cJustif
			MsUnlock()
			fwAlertSuccess("OP removida com sucesso","Remocao de OP")
			fUpdSC2()
			changeSC2()
		EndIf

	EndIf


Return

Static Function validarProdFusao()

	If Empty(cProdVazamento)
		Return .T.
	EndIf

	cDescVazamento := ""
	DbSelectArea("SB1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SB1")+cProdVazamento)
		FWAlertError("Produto nao encontrado!!","Produto vazamento")
		Return .F.
	EndIf

	If SB1->B1_LOCPAD # "22"
		FWAlertError("Produto selecionado deve ser do armazem 22!!","Produto vazamento")
		Return .F.
	Else
		cDescVazamento := SB1->B1_DESC
	EndIf
	oDescVazamento:Refresh()

	If !FWAlertYesNo("Confirma a reclassificacao para o produto ? "+SB1->B1_COD+SB1->B1_DESC,"Troca de produto")
		Return .F.
	EndIf

	DbSelectArea("SC2")
	DbSetOrder(1)
	If DbSeek(xFilial("SC2")+cOp)
		If Empty(SC2->C2_DATRF)
			Reclock("SC2",.F.)
			If Empty(SC2->C2_XCODORI)
				SC2->C2_XCODORI := SC2->C2_PRODUTO
			EndIf
			SC2->C2_PRODUTO := cProdVazamento
			MsUnlock()
		EndIf
		fUpdSC2()
		changeSC2()
		fwAlertInfo("Alteracao do produto vazamento realizada com sucesso!! Confira a analise com o novo produto selecionado. Caso necessite, realize a troca novamente.", "Troca de produto")
	EndIf
Return



Static Function validaTipoSucata()
	If nTipoSucata == "1"
		cCodSub := cCodEscoria //Padr("4000009",15) //escoria
	ElseIf nTipoSucata == "2"
		cCodSub := cCodSucGera //Padr("4000005",15)
	Else
		cCodSub := Space(15)
	EndIf
	oCodSub:Refresh()
	DbSelectArea("SB1")
	DbSetOrder(1)
	If DbSeek(xFilial("SB1")+cCodSub)
		cDescSub := SB1->B1_DESC
		cLocalSub   := SB1->B1_LOCPAD
	Else
		cLocalSub   := ""
		cDescSub := ""
	EndIf
	oDescSub:Refresh()
	oLocalSub:Refresh()
	If nTipoSucata == "2"
		oLingoteira:Show()
	Else
		lLingoteira := .F.
		oLingoteira:Hide()
	EndIf
	fLingoteira()
Return .T.

User function aSZH_V3()
	Local _cChave := DTOS(Date())+Replace(Time(),':','')

	If ReadVar() == "M->ZH_VALOR"
		DbSelectArea("SZH")
		DbSetOrder(1)
		If DbSeek(xFilial("SZH")+cOp+GdFieldGet("QP7_ENSAIO",oGetEnsaios:nAt,,oGetEnsaios:aHeader,oGetEnsaios:aCols))
			Reclock("SZH",.F.)
		Else
			Reclock("SZH",.T.)
			SZH->ZH_FILIAL  := xFilial("SZH")
			SZH->ZH_OP      := cOp
			SZH->ZH_ENSAIO  := GdFieldGet("QP7_ENSAIO",oGetEnsaios:nAt,,oGetEnsaios:aHeader,oGetEnsaios:aCols)
			SZH->ZH_SEQ     := _cChave
			GdFieldPut("ZH_SEQ",_cChave,oGetEnsaios:nAt,oGetEnsaios:aHeader,oGetEnsaios:aCols)
		EndIf
		SZH->ZH_VALOR   := M->ZH_VALOR
		MsUnlock()
		fwAlertSuccess("Valor atualizado com sucesso!!!","Dados de vazamento")
		oGetEnsaios:Refresh()
	EndIf

Return .T.

Static Function calculaBalanco()
	If cTipoOp == "T"
		nProdReal := nQtdKg
		nProdRejeitada := 0
	Else
		If nBitola > 0
			nProdReal := Round(nQtdPcs * nComprimento * _aFator[nBitola],2)
			nProdRejeitada := Round(nPcsPerda * nComprimento * _aFator[nBitola],2)
		ElseIf Alltrim(cProduto) == Alltrim(cProdSucatado)
			nProdRejeitada := nProdReal
			nProdReal := 0
			//     nProdReal := nQtdKG
		EndIf
	EndIf

	nEntTotal   := nCargaTot+nLasIni+nConsTibal
	nSaiReal    := nProdReal+nSucGerada+nEscReal+nProdRejeitada+nPoPretoReal
	nSaiEst     := nProdEst
	nLasFinRea  := nEntTotal-nSaiReal

	xCalcTibal(.F.)

	If nEntTotal >0
		nPrmReal     := (nSaiReal+nLasFinRea-nEscReal)/nEntTotal*100
		nPrmEst     := nSaiEst/nEntTotal*100
	Else
		nPrmReal     := 0
	EndIf
	oProdReal:Refresh()
	oPrmReal:Refresh()
	oPrmReal1:Refresh()
	oPrmEst:Refresh()
	oProdRejeitada:Refresh()
	oEntTotal:Refresh()
	oSaiReal:Refresh()
	oLasFinRea:Refresh()
	oPoPretoReal:Refresh()
	oPoPretoEst:Refresh()
	oWnd := GetWndDefault()
	if oWnd != Nil
		GetdRefresh()
	endif

	oFolderApontamento:Refresh()
	oFolderCabecalho:Refresh()

Return


Static Function validaPecas()

	If cTipoOp != "T"
		If nBitola > 0
			nQtdKg := Round(nQtdPcs * nComprimento * _aFator[nBitola],2)
		Else
			nQtdKg := 0
		EndIf
	EndIf
	oQtdKg:Refresh()
	oQtdPcs:Refresh()
Return .T.

Static Function codigosFusao()
	Local _cProduto := ""
	Local _aCampos := {"B1_COD","B1_XGRLIGA","B1_XVARIAN","B1_XBITOLA","B1_XCOMPRI","B1_DESC"}
	Local nFilBitola := 0
	Local cFilLiga := Space(5)
	Local cFilVar := Space(2)
	Private oDlgProdutos
	Private oGetProdutos
	Private oBtnSeleciona
	Private oBtnFechar
	Public  __cProduto  := Space(15)

	cQry := "SELECT B1_COD,B1_DESC,B1_TIPO,B1_UM,B1_XGRLIGA,B1_XVARIAN,B1_XBITOLA,B1_XCOMPRI " + _crlf
	cQry += "FROM "+RetSQLName("SB1")+" SB1 WITH (NOLOCK) " + _crlf
	cQry += "WHERE SB1.D_E_L_E_T_='' AND B1_FILIAL='"+xFilial("SB1")+"' AND B1_MSBLQL<>'1' AND B1_LOCPAD IN ('22') " + _crlf
	// cQry += "AND B1_XBITOLA='"+cValToChar(nBitola)+"' " + _crlf
	// cQry += "AND B1_XGRLIGA='"+cLigaASTM+"' " + _crlf
	// cQry += "AND B1_XVARIAN='"+cVariante+"' " + _crlf
	cQry += "ORDER BY B1_COD " + _crlf

	DEFINE MSDIALOG oDlgProdutos TITLE "Consulta Produtos" FROM 000, 000  TO 500, 1000 COLORS 0, 16777215 PIXEL
	@ 005, 005 BUTTON oBtnSeleciona PROMPT "&Selecionar" SIZE 042, 012 OF oDlgProdutos PIXEL Action(selecSB1(@oDlgProdutos,@oGetProdutos,@_cProduto))
	@ 005, 065 SAY oSay15 PROMPT "Liga:" SIZE 025, 007 OF oDlgProdutos COLORS 0, 16777215 PIXEL
	@ 005, 100 MSGET oFilLiga VAR cFilLiga SIZE 030, 012 OF oDlgProdutos COLORS 0, 16777215 PIXEL valid(fUpdGet(@oGetProdutos,changeFil(nFilBitola,cFilLiga,cFilVar)))
	@ 005, 165 SAY oSay15 PROMPT "Variante:" SIZE 025, 007 OF oDlgProdutos COLORS 0, 16777215 PIXEL
	@ 005, 200 MSGET oFilVar VAR cFilVar SIZE 010, 012 OF oDlgProdutos COLORS 0, 16777215 PIXEL Picture "@!" valid(fUpdGet(@oGetProdutos,changeFil(nFilBitola,cFilLiga,cFilVar)))
	@ 005, 265 SAY oSay15 PROMPT "Bitola:" SIZE 025, 007 OF oDlgProdutos COLORS 0, 16777215 PIXEL
	@ 005, 300 MSGET oFilBitola VAR nFilBitola SIZE 010, 012 OF oDlgProdutos COLORS 0, 16777215 PIXEL Picture "99" valid(fUpdGet(@oGetProdutos,changeFil(nFilBitola,cFilLiga,cFilVar)))

	// @ 005, 365 BUTTON oBtnSeleciona PROMPT "&Filtrar" SIZE 042, 012 OF oDlgProdutos PIXEL Action(fUpdGet(@oGetProdutos,changeFil(nFilBitola,cFilLiga,cFilVar)))
	@ 005, 450 BUTTON oBtnFechar PROMPT "&Cancelar" SIZE 042, 012 OF oDlgProdutos PIXEL Action(oDlgProdutos:end())
	fMontaGet(@oDlgProdutos,@oGetProdutos,_aCampos)
	fUpdGet(@oGetProdutos,cQry)
	ACTIVATE MSDIALOG oDlgProdutos CENTERED

	cProdVazamento := _cProduto
	oProdVazamento:Refresh()
	validarProdFusao()
Return .T. //(_cProduto,_cLocal)

Static Function changeFil(nFilBitola,cFilLiga,cFilVar)

	cQry := "SELECT B1_COD,B1_DESC,B1_TIPO,B1_UM,B1_XGRLIGA,B1_XVARIAN,B1_XBITOLA,B1_XCOMPRI " + _crlf
	cQry += "FROM "+RetSQLName("SB1")+" SB1 WITH (NOLOCK) " + _crlf
	cQry += "WHERE SB1.D_E_L_E_T_='' AND B1_FILIAL='"+xFilial("SB1")+"' AND B1_MSBLQL<>'1' AND B1_LOCPAD IN ('22') " + _crlf
	If nFilBitola > 0
		cQry += "AND B1_XBITOLA='"+cValToChar(nFilBitola)+"' " + _crlf
	EndIf
	If !Empty(cFilLiga)
		cQry += "AND B1_XGRLIGA='"+cFilLiga+"' " + _crlf
	EndIf
	If !Empty(cFilVar)
		cQry += "AND B1_XVARIAN='"+cFilVar+"' " + _crlf
	EndIf
	cQry += "ORDER BY B1_COD " + _crlf


Return cQry
Static Function uEstFusao()
	Local _cProduto := ""
	Local _cLocal := ""
	Local _aCampos := {"B1_COD","B1_DESC","B2_LOCAL","B2_QATU","B2_QEMP"}
	Private oDlgGetDados
	Private oGetDados
	Private oBtnSeleciona
	Private oBtnCloseEst
	Public  __cProduto  := Space(15)
	Public  __cLocal    := Space(2)

	cQry := "SELECT B1_COD,B1_DESC,B1_TIPO,B1_UM,B2_LOCAL,B2_QATU,B2_QEMP " + _crlf
	cQry += "FROM "+RetSQLName("SB2")+" SB2 WITH (NOLOCK) " + _crlf
	cQry += "   INNER JOIN "+RetSQLName("SB1") +" SB1 WITH (NOLOCK) ON SB1.D_E_L_E_T_='' AND " + U_xFilJoin("SB1","B2_FILIAL") + " AND B1_COD=B2_COD  " + _crlf //AND B1_FILIAL=SUBSTRING(C2_FILIAL,1,2)
	cQry += "WHERE SB2.D_E_L_E_T_='' AND B2_FILIAL='"+cFilAnt+"' AND B1_MSBLQL<>'1' AND B2_LOCAL IN ('25','33') " + _crlf
	cQry += "ORDER BY B1_COD " + _crlf

	DEFINE MSDIALOG oDlgGetDados TITLE "Consulta Estoque" FROM 000, 000  TO 500, 1000 COLORS 0, 16777215 PIXEL
	@ 005, 005 BUTTON oBtnSeleciona PROMPT "&Selecionar" SIZE 042, 012 OF oDlgGetDados PIXEL Action(selecSB2(@oDlgGetDados,@oGetDados,@_cProduto,@_cLocal))
	@ 005, 065 BUTTON oBtnCloseEst PROMPT "&Cancelar" SIZE 042, 012 OF oDlgGetDados PIXEL Action(oDlgGetDados:end())
	fMontaGet(@oDlgGetDados,@oGetDados,_aCampos)
	fUpdGet(@oGetDados,cQry)
	ACTIVATE MSDIALOG oDlgGetDados CENTERED
	cProdReq := _cProduto
	validaProdReq(cProdReq)
	oProdReq:setFocus()
	conout(_cProduto)
	conout(_cLocal)
	// MessageBox(_cProduto+_cLocal,"Resultado",2)
Return .T. //(_cProduto,_cLocal)


Static Function fMontaGet(oDlgGet,oGetGet,_aFields)
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aFields := _aFields
	Local aAlterFields := {}

	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	// Define field values
	For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)

	oGetGet := MsNewGetDados():New( 020, 005, 200, 500, /*GD_INSERT+GD_DELETE+GD_UPDATE*/, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,1, 999, "AllwaysTrue", "", "AllwaysTrue", oDlgGet, aHeaderEx, aColsEx)
	// oGetSC2:BChange := {||changeSC2()}
	// fUpdSC2()
Return

Static Function fUpdGet(oGet,cQry)
	Local _aLinha := {}
	Local _x := 0
	TcQuery cQry New Alias "TMPX"
	// TCSetField("TMPX","D3_EMISSAO","D",/*nSize*/,/*nPrecision*/)
	DbSelectArea("TMPX")
	DbGotop()
	_aStru := oGet:aHeader
	If  !TMPX->(Eof())
		oGet:aCols := {}
		While !TMPX->(Eof())
			_aLinha := {}
			For _x := 1 to len(_aStru)
				_cCpo := _aStru[_x,2]
				AADD(_aLinha,TMPX->&(_cCpo))
			Next
			AADD(_aLinha,.F.)
			AADD(oGet:aCols,_aLinha)
			TMPX->(DbSkip())
		EndDo
	Else
		oGet:aCols := {}
		For _x := 1 to len(_aStru)
			_cCpo := _aStru[_x,2]
			AADD(_aLinha,criavar(_cCpo))
		Next
		AADD(_aLinha,.F.)
		AADD(oGet:aCols,_aLinha)
	EndIf
	TMPX->(DbCloseArea())
	oGet:Refresh()
Return .t.

Static Function selecSB2(oDlgGet,oGetGet,_cProduto,_cLocal)
	Private aCols := oGetGet:aCols
	Private aHeader := oGetGet:aHeader
	Private n := oGetGet:nAt

	_cProduto   := GdFieldGet("B1_COD")
	_cLocal     := GdFieldGet("B2_LOCAL")
	__cProduto  := _cProduto
	__cLocal  := _cLocal
	oDlgGet:End()

Return
Static Function selecSB1(oDlgGet,oGetGet,_cProduto)
	Private aCols := oGetGet:aCols
	Private aHeader := oGetGet:aHeader
	Private n := oGetGet:nAt

	_cProduto   := GdFieldGet("B1_COD")
	__cProduto  := _cProduto
	oDlgGet:End()
Return

Static Function validarDestino()
	cOpDestino := ""
	oOpDestino:Refresh()
	If Empty(cSH1Destino)
		Return .T.
	EndIf
	If cSH1Destino == cRecurso
		MessageBox("Destino disponivel apenas para outros fornos!!","Destino do metal",0)
		Return .F.
	EndIf
	If !"FORNO" $ cSH1Destino
		MessageBox("Destino disponivel apenas para fornos!!","Destino do metal",0)
		Return .F.
	Else
		DbSelectArea("SH1")
		DbSetOrder(1)
		If !DbSeek(xFilial("SH1")+cSH1Destino)
			MessageBox("Destino possivel apenas para fornos!!","Destino do metal",0)
			Return .F.
		Else
			If Empty(SH1->H1_XOPCORR)
				MessageBox("Forno de destino nao tem uma OP em execucao","Destino do metal",0)
				Return .f.
			EndIf
			DbSelectArea("SC2")
			DbSetOrder(1)
			If DbSeek(xFilial("SC2")+SH1->H1_XOPCORR)
				If !Empty(SC2->C2_DATRF)
					MessageBox("Forno de destino nao tem uma OP em execucao","Destino do metal",0)
					Return .f.
				Else
					cOpDestino := SH1->H1_XOPCORR
					oOpDestino:Refresh()
				EndIf
			EndIf
		EndIf
	EndIf

Return .T.

Static Function salvarEmpeno()
	Local _cChave := DTOS(Date())+Replace(Time(),':','')
	Local _x := 1
	If nEmpeno > 0
		Reclock("SZH",.T.)
		SZH->ZH_FILIAL  := xFilial("SZH")
		SZH->ZH_OP      := cOp
		SZH->ZH_ENSAIO  := "EMPENO"
		SZH->ZH_SEQ     := _cChave
		SZH->ZH_VALOR   := nEmpeno
		MsUnLock()
		nEmpeno := 0
		FWAlertInfo("Empeno gravado com sucesso!!!","Empeno")
	EndIf

	For _x := 1 to Len(oGetEmpenos:aCols)
		If oGetEmpenos:aCols[_x,len(oGetEmpenos:aHeader)+1]
			DbSelectArea("SZH")
			DbSetOrder(1)
			If DbSeek(xFilial("SZH")+cOp+Padr("EMPENO",8)+GdFieldGet("ZH_SEQ",_x,,oGetEmpenos:aHeader,oGetEmpenos:aCols))
				Reclock("SZH",.F.)
				DbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next
	fUpdEmpenos()


Return

Static Function validarRecurso()

	If Empty(cRecurso)
		Return .T.
	EndIf

	If !"FORNO" $ cRecurso
		cRecurso := Space(6)
		Return .T.
	EndIf


	DbSelectArea("SH1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SH1")+cRecurso)
		FWAlertError("Recurso nao localizado!!","Recurso")
		Return .F.
	EndIf

Return .T.

Static Function lerSpectro
	_cArea := GetArea()
	msgrun("Spectro","Spectro 2",{||U_rdSpec2()})
	msgrun("Spectro","Spectro 2",{||U_rdSpec3()})
	msgRun("Spectro","Buscando dados atualizados",{||fUpdSZ8()})
	RestArea(_cArea)
Return

/*=================================================================
Autor: Vinicius N. de Oliveira
Data: 15/05/2026
Consultoria: FixSystem
Info: Regra para cálculo e movimentação do pópreto na SD3
*==================================================================*/
Static Function xCalcPoPreto(_cNumSeq)

	Local _nTaxaPoPreto := 0
	Local _nQtdProd4472 := 0
	Local  nConsumoPo   := 0
	Local _cQryZZ3      := ""
	Local _cQrySD3      := ""

	// Buscar Taxa de Geração na ZZ3 com vigência ativa
	// Índice: ZZ3_CODPRO = produto da OP (cProduto)
	_cQryZZ3 := "SELECT ZZ3_TAXA "                                  + _crlf
	_cQryZZ3 += "FROM " + RetSQLName("ZZ3") + " ZZ3 WITH (NOLOCK) "               + _crlf
	_cQryZZ3 += "WHERE ZZ3.D_E_L_E_T_ = '' "                        + _crlf
	_cQryZZ3 += "  AND ZZ3_FILIAL = '" + xFilial("ZZ3") + "' "      + _crlf
	_cQryZZ3 += "  AND ZZ3_CODPRO = '4000452' "                     + _crlf
	_cQryZZ3 += "  AND ZZ3_DTINI <= '" + DToS(Date()) + "' "        + _crlf
	_cQryZZ3 += "  AND ZZ3_DTFIM >= '" + DToS(Date()) + "' "        + _crlf

	TcQuery _cQryZZ3 New Alias "TMPZZ3"

	DbSelectArea("TMPZZ3")
	DbGotop()

	If !TMPZZ3->(Eof())
		_nTaxaPoPreto := TMPZZ3->ZZ3_TAXA
	EndIf

	TMPZZ3->(DbCloseArea())

	// Taxa encontrada e vigente — buscar quantidade na SD4
	// Soma D4_QUANT para o produto 4000472 na OP atual
	If _nTaxaPoPreto > 0

		_cQrySD3 := "SELECT SUM(D3_QUANT) AS TOTAL_QUANT "              + _crlf
		_cQrySD3 += "FROM " + RetSQLName("SD3") + " SD3 WITH (NOLOCK) "               + _crlf
		_cQrySD3 += "WHERE SD3.D_E_L_E_T_ = '' "                        + _crlf
		_cQrySD3 += "  AND D3_FILIAL = '" + xFilial("SD3") + "' "       + _crlf
		_cQrySD3 += "  AND D3_OP     = '" + AllTrim(cOp) + "' "         + _crlf
		_cQrySD3 += "  AND D3_COD    = '4000472'"                       + _crlf
		_cQrySD3 += "  AND D3_TM     = '501'"                           + _crlf
		_cQrySD3 += "  AND D3_ESTORNO <> 'S'"                           + _crlf
		_cQrySD3 += "  AND D3_NUMSEQ  = '"+_cNumSeq+"'"                 + _crlf

		TcQuery _cQrySD3 New Alias "TMPSD3"

		TCSetField("TMPSD3","TOTAL_QUANT","N",15,4)

		DbSelectArea("TMPSD3")
		TMPSD3->(DbGotop())

		If !TMPSD3->(Eof()) 
			_nQtdProd4472 := TMPSD3->TOTAL_QUANT
		Endif 
					
		TMPSD3->(DbCloseArea())

		//  Calcular e apresentar Pó Preto (+)
		//  Fórmula: Taxa ZZ3 * Qtd produto 4000472 na SD4
		If _nQtdProd4472 > 0

			nConsumoPo   := Round(((_nTaxaPoPreto * _nQtdProd4472) / 100),2)	
			nPoPretoReal += nConsumoPo
			nPoPretoEst  += nConsumoPo

			oPoPretoReal:Refresh()
			oPoPretoEst:Refresh()

			If !MTA241(_cTmDE0,"4000452","02",nConsumoPo,cOp,'',_cNumSeq)
				DisarmTransaction()
			Else 
				fUpdSD3()
				fUpdPerdas()
			Endif
						
		Endif 

	Endif 

Return

/*/{Protheus.doc} xCalcTibal
Regra para cálculo do consumo de Tibal da OP e movimentação na SD3
@type function
@author Vinicius N. de Oliveira
@since 08/10/2026
@param lGeraOpTibal, logical, Se .T. gera o movimento do Tibal na SD3; se .F. apenas calcula e apresenta o valor
@return logical, .F. se a geração do movimento na SD3 falhar; .T. nos demais casos
/*/
Static Function xCalcTibal(lGeraOpTibal)

	Local nSaldoCod1 := Posicione("SB2",1,xFilial("SB2")+AvKey("1008781","B2_COD")+"25","B2_QATU") //Tibal Evolution
	Local nSaldoCod2 := Posicione("SB2",1,xFilial("SB2")+AvKey("1008266","B2_COD")+"25","B2_QATU") //Optfine
	Local cProdTibal := ""
	Local cPocoOP    := Posicione("SC2",1,xFilial("SC2")+cOp,"C2_XPOCO")
	Local cTpLiga    := Posicione("SZ6",1,xFilial("SZ6")+AvKey(cLigaASTM,"Z6_GRLIGA")+AvKey(cVariante,"Z6_VARIAN"),"Z6_TIPO")
	Local nConsMedio := 0
	Local lRet       := .T.

	//Zera o valor para não manter o cálculo de outra OP aberta na mesma tela
	nConsTibal := 0

	If cTpLiga == "P"
		If cPocoOP == "1"
			nConsMedio := 1.98
		Elseif cPocoOP == "2"
			nConsMedio := 2.16
		Elseif cPocoOP == "3"
			nConsMedio := 1.09
		Endif
	Else
		If cPocoOP == "1"
			nConsMedio := 0.693
		Elseif cPocoOP == "2"
			nConsMedio := 0.759
		Elseif cPocoOP == "3"
			nConsMedio := 0.682
		Endif
	Endif

	If nConsMedio > 0
		nConsTibal := Round(((nQtdKg - nProdRejeitada)/1000) * nConsMedio, TamSX3("D3_QUANT")[2])
		//Produção líquida zerada ou negativa (ex.: OP sucatada) não gera consumo de Tibal
		If nConsTibal < 0
			nConsTibal := 0
		Endif
	Endif

	oTibal:Refresh()

	If nSaldoCod1 >= nConsTibal
		cProdTibal := "1008781"
	Elseif nSaldoCod2 >= nConsTibal
		cProdTibal := "1008266"
	Else
		cProdTibal := "1008781"
	Endif

	//Calcular e apresentar Tibal (+)
	If nConsTibal > 0 .And. lGeraOpTibal

		//Em caso de erro, a MTA241 já exibe o log e desarma a transação
		If !MTA241(_cTmRE0,cProdTibal,"25",nConsTibal,cOp,'','')
			lRet := .F.
		Else
			fUpdSD3()
			fUpdPerdas()
		Endif

	Endif

Return lRet

/*/{Protheus.doc} fLingoteira
Habilita a altura do bloco e bloqueia a qtde quando a lingoteira for assinalada.
/*/
Static Function fLingoteira()
	If lLingoteira
		oSayAltBloco:Show()
		oAltBloco:Show()
		If nAltBloco > 0
			nQtdeSub := fPesoLingoteira(nAltBloco)
		Else
			nQtdeSub := 0
		EndIf
	Else
		nAltBloco := 0
		oSayAltBloco:Hide()
		oAltBloco:Hide()
	EndIf
	If lLingoteira
		oAltBloco:Enable()
		oQtdeSub:Disable()
	Else
		oAltBloco:Disable()
		If _lOpAberta .and. !Empty(cFusao)
			oQtdeSub:Enable()
		EndIf
	EndIf
	oLingoteira:Refresh()
	oAltBloco:Refresh()
	oQtdeSub:Refresh()
Return .T.

/*/{Protheus.doc} fPesoLingoteira
Calcula o peso (kg) do bloco de aluminio da lingoteira a partir da altura (cm).
Mesmo calculo da planilha "Calculo de peso do bloco da lingoteira":
tronco de piramide retangular, descontando os cantos arredondados.
/*/
Static Function fPesoLingoteira(nAltura)
	Local nLargBase := 150    // largura base (cm)
	Local nCompBase := 52     // comprimento base (cm)
	Local nLargTopo := 168    // largura topo (cm)
	Local nCompTopo := 69.5   // comprimento topo (cm)
	Local nRaio     := 10     // raio dos cantos (cm)
	Local nDensid   := 2.7    // densidade aluminio (g/cm3)
	Local nCoefLarg := (nLargTopo - nLargBase) / nLingAltTot
	Local nCoefComp := (nCompTopo - nCompBase) / nLingAltTot
	Local nPi       := 3.14159265358979
	Local nVolume   := 0

	nVolume := nLargBase * nCompBase * nAltura ;
		+ ((nLargBase * nCoefComp + nCoefLarg * nCompBase) / 2) * (nAltura ^ 2) ;
		+ ((nCoefLarg * nCoefComp) / 3) * (nAltura ^ 3) ;
		- nAltura * (4 - nPi) * (nRaio ^ 2)

Return Round(nVolume * (nDensid / 1000), 2)

/*/{Protheus.doc} fFiltrouSC2
Depois do filtro, posiciona na primeira OP do resultado e carrega o cabecalho.
Sem isso o cabecalho continuava com a OP anterior e, com uma unica linha no
resultado, nao havia como trocar de linha para disparar o changeSC2().
/*/
Static Function fFiltrouSC2()
	oGetSC2:nAt := 1
	oGetSC2:oBrowse:nAt := 1
	If !Empty(GdFieldGet("C2_OP",1,,oGetSC2:aHeader,oGetSC2:aCols))
		changeSC2()
	EndIf
	oGetSC2:Refresh()
Return
Static Function fChkDic()
	Local aCampos := {}
	Local aFalta  := {}
	Local cAlias  := ""
	Local cMsg    := ""
	Local _nI     := 0
	Local _nJ     := 0

	aAdd(aCampos,{"SC2",{"C2_XFUSAO","C2_XQTREAL","C2_XSH1DES","C2_XOPDEST","C2_XCODORI","C2_XJUSTIF","C2_XDTPROD","C2_XSEQ","C2_XQTDPER","C2_XQTDMES","C2_XHINREA","C2_XHFIREA","C2_XDINREA","C2_XDFIREA","C2_XCOMREA","C2_XPOCO"}})
	aAdd(aCampos,{"SH1",{"H1_XOPCORR","H1_XCODLAS","H1_XFUSAO","H1_XLOCLAS","H1_XSTATUS","H1_XMOTPAR","H1_XHRPARA","H1_XDTPARA"}})
	aAdd(aCampos,{"SB1",{"B1_XVARIAN","B1_XGRLIGA","B1_XBITOLA","B1_XCOMPRI","B1_XRM"}})
	aAdd(aCampos,{"SD3",{"D3_XSEQVIN"}})
	aAdd(aCampos,{"SH6",{"H6_XOP","H6_XCOMPRI"}})
	aAdd(aCampos,{"SZ6",{"Z6_TIPO","Z6_GRLIGA","Z6_VARIAN"}})
	aAdd(aCampos,{"SZ7",{"Z7_ENSAIO","Z7_MIN","Z7_MAX","Z7_NOMINAL","Z7_GRLIGA","Z7_VARIAN"}})
	aAdd(aCampos,{"SZ8",{"Z8_DTHR","Z8_REAL","Z8_FUSAO","Z8_AMOSTRA","Z8_NOMINAL","Z8_FINAL","Z8_ENSAIO"}})
	aAdd(aCampos,{"SZE",{"ZE_TEMPLIB","ZE_TEMPMES","ZE_TEMPAGU","ZE_VAZARGO","ZE_VAZAGUA","ZE_VELVAZA","ZE_VELREFI"}})
	aAdd(aCampos,{"SZH",{"ZH_OP","ZH_ENSAIO","ZH_SEQ","ZH_VALOR"}})
	aAdd(aCampos,{"ZZ3",{"ZZ3_CODPRO","ZZ3_DTINI","ZZ3_DTFIM","ZZ3_TAXA"}})

	For _nI := 1 To Len(aCampos)
		cAlias := aCampos[_nI,1]
		If !AliasInDic(cAlias)
			aAdd(aFalta,"Tabela "+cAlias)
			Loop
		EndIf
		DbSelectArea(cAlias)
		For _nJ := 1 To Len(aCampos[_nI,2])
			If (cAlias)->(FieldPos(aCampos[_nI,2,_nJ])) == 0
				aAdd(aFalta,aCampos[_nI,2,_nJ])
			EndIf
		Next _nJ
	Next _nI

	If !Empty(aFalta)
		cMsg := "Tabelas/campos nao encontrados no dicionario deste ambiente:"+CRLF+CRLF
		aEval(aFalta,{|x| cMsg += x+CRLF})
		cMsg += CRLF+"Crie no Configurador antes de usar a rotina."
		FwAlertError(cMsg,"Dicionario incompleto")
		Return .F.
	EndIf

Return .T.
