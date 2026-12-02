//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CXInclude2.ch  v1.38 (02/12/2026)
@description	Conjunto de comanandos básicos para auxiliar no desenvolvimento de fontes
@autor			Cirilo Rocha
@since			07/01/2026
@obs			Feito outro include para ficar independente das Libs CX
-------------------------------------------------------------------------------------------------*/

//#############################################################################
//#############################################################################
//#############################################################################
//########################## DEFINIÇÕES GERAIS ################################
//#############################################################################
//#############################################################################
//#############################################################################

#Define _NomeProg_		_fNomeProg_(0)		//-- Nome Original do Fonte
#Define _NomeProg2_		_fNomeProg2_(0)		//-- Remove CUSTOM.
#Define _NomeProg3_		_fNomeProg3_(0)		//-- Apenas final do NameSpace
#Define _LINHA_			_fLINHA_(0)
#Define _MsgLinha_		_fMsgLinha_(0)


#Define _LINOK_				'S'+_LINHA_
#Define _LINERRO_			'E'+_LINHA_
#Define _LINALERT_			'A'+_LINHA_
#Define _LININFO_			'I'+_LINHA_


//-- Pseudo-funções para obtenção de nome do programa e linha atual com parâmetro de linha
#xTranslate _fLINOK_(<nL>)		=>	'S'+_fLINHA_(<nL>)
#xTranslate _fLINERRO_(<nL>)	=>	'E'+_fLINHA_(<nL>)
#xTranslate _fLINALERT_(<nL>)	=>	'A'+_fLINHA_(<nL>)
#xTranslate _fLININFO_(<nL>)	=>	'I'+_fLINHA_(<nL>)


//-- Pseudo-funções para obtenção de nome do programa e linha atual
#xTranslate _fNomeProg_(<nL>)	=>	RetFileName(ProcSource(<nL>))
#xTranslate _fNomeProg2_(<nL>)	=>	UpStrTran(_fNomeProg_(<nL>),'CUSTOM.','')
#xTranslate _fNomeProg3_(<nL>)	=>	SubStr(_fNomeProg_(<nL>),RAt('.',_fNomeProg_(<nL>))+1)


#xTranslate _fLINHA_(<nL>)		=>	StrZero(ProcLine(<nL>),5)
#xTranslate _fMsgLinha_(<nL>)	=>	_fNomeProg2_(<nL>)+'('+_fLINHA_(<nL>)+')'


#Define _MgsMainWind_	oMainWnd:cTitle(Left(oMainWnd:cTitle,IIF('['$oMainWnd:cTitle,At('[',oMainWnd:cTitle)-1,99))+' ['+_NomeProg2_+'_v'+_cVersao+' | '+_cDtVersao+']')		//-- Mostra versão no título da janela


//-- Posições dbStruct()
#Define _nST_CPO1_			1
#Define _nST_TIP2_			2
#Define _nST_TAM3_			3
#Define _nST_DEC4_			4


//-- Posições FwTamSX3(cCpo)
#Define _nX3_TAM1_			1
#Define _nX3_DEC2_			2
#Define _nX3_TIP3_			3


//-- Posições FwSx3Util():GetFieldStruct(cCpo) e FwSx3Util():GetListFieldsStruct(cAlias , lVirtual , lObrigat)
#Define _nX3_NOME1_			1
#Define _nX3_TIPO2_			2
#Define _nX3_TAMA3_			3
#Define _nX3_DECI4_			4
#Define _nX3_PICT5_			5


//-- Posições do retorno da função FwGetSX5(cTable,cChave,[cIdiom])
#Define _nX5_FILIAL1_		1
#Define _nX5_TABELA2_		2
#Define _nX5_CHAVE3_		3
#Define _nX5_DESCRI4_		4


//-- Retornos da função Directory (https://tdn.totvs.com/display/tec/Directory)
#Define _nDIR_ARQ_NOME1_	1
#Define _nDIR_ARQ_TAM2_		2
#Define _nDIR_ARQ_DATA3_	3
#Define _nDIR_ARQ_HORA4_	4
#Define _nDIR_ARQ_TIPO5_	5


//-- Ordenação da função Directory
#Define _nDIR_ORD_NOME1_	1
#Define _nDIR_ORD_DATA2_	2
#Define _nDIR_ORD_TAM3_		3


#Define _CR_		Chr(13)
#Define _LF_		Chr(10)
#Define _TAB_		Chr(09)


#Define _lRotAuto_	(		FWIsInCallStack('FWMVCRotAuto') ;	//-- Execauto MVC
					.Or.	FWIsInCallStack('MSExecAuto') 	;	//-- Execauto padrão
					.Or.	FWIsInCallStack('EnchAuto') 	;	//-- Execauto enchoice
					.Or.	FWIsInCallStack('mBrowseAuto')	;	//-- Execauto browser
					.Or.	IsBlind() 						;	//-- Sem Interface
					.Or.	( Type('lMSHelpAuto') == 'L' .And. lMSHelpAuto )	;
					.Or.	GetRemoteType() == NO_REMOTE 	;	//-- Se SmartClient (-1)
					.Or.	(Type('__cInterNet') == 'C' .And. __cInterNet == 'AUTOMATICO') ;	//-- Rotina automática
					)

//					.Or.	Type('lMsErroAuto') == 'L' 		;	//-- Existe a variável de execauto -- NÃO USAR PORQUE TEM ROTINAS QUE CRIAM A VARIÁVEL

#Define _AMBIENTE_CARREGADO_	AMBIENTE_CARREGADO

#Define AMBIENTE_CARREGADO	(	Type('cEmpAnt') == 'C' .And. ;
								Type('cFilAnt') == 'C' .And. ;
								Select('SX2') > 0 )


#define _TamX3_CAMPO_	_TamX3_CAMPO
#define _TamX3_CAMPO	10


//-- Facilitadores para uso de NameSpaces!
#IFDEF _NAMESPACE_
	#Define _CNAMESPACE_	\'_NAMESPACE_.\'								//-- PARA USO EM CHAMADAS STRING
	#Define _CNS_LOAD_		\'_NAMESPACE_.QUALQUERCOISA\'					//-- NÃO ENTENDO PORQUE PRECISA TER ALGUM SUFIXO PARA FUNCIONAR!!!
	NAMESPACE	_NAMESPACE_
#ENDIF


//-- Facilitadores para uso de NameSpaces!
#IFDEF _USE_NAMESPACE_
	#Define _CUSE_NAMESPACE_	\'_USE_NAMESPACE_.\'						//-- PARA USO EM CHAMADAS STRING
	#Define _CUNS_LOAD_			\'_USE_NAMESPACE_.QUALQUERCOISA\'			//-- NÃO ENTENDO PORQUE PRECISA TER ALGUM SUFIXO PARA FUNCIONAR!!!
	USING NAMESPACE	_USE_NAMESPACE_
#ENDIF


//-- Parâmetros usados em MVC
#Define nTP_MODEL		1	//-- Apenas por compatibilidade com fontes legados CX
#Define nTP_VIEW		2	//-- Apenas por compatibilidade com fontes legados CX

#Define _nTP_MODEL1_	1
#Define _nTP_VIEW2_		2


#Define nPE_MVC_MODEL		1
#Define nPE_MVC_IDPONTO		2
#Define nPE_MVC_IDMODEL		3
#Define nPE_MVC_LINHA		4


#Define MODEL_OPERATION_PRINT	8
#Define MODEL_OPERATION_COPY	9


//Parâmetros obrigatórios
#xCommand PARAMOBR [ <param> VAR ] <varname> ;
	[ MESSAGE <message> ] ;
	=> ;
	If (ValType(<varname>) == 'U' ) ;;
		UserException("argumento #"+<"param">+", parâmetro "+<"varname">+" erro, é obrigatório e está NULL. " [ MESSAGE <message> ]) ;;
	EndIf


//#############################################################################
//#############################################################################
//#############################################################################
//################### CONJUNTO DE PSEUDO-FUNÇÕES GERAIS! ######################
//#############################################################################
//#############################################################################
//#############################################################################

//-- Pseudo-Função para Concatenar Textos
#xTranslate _CXConcTxt(<cTexto>,<cTxtAdic>,<cSep>) => ;
	<cTexto>+If(Empty(<cTexto>).Or.Empty(<cTxtAdic>),'',<cSep>)+<cTxtAdic>


//-- Pseudo-Função para completar com zeros a esquerda, sem truncar o conteúdo se for maior, evidencia erro se vier maior
#xTranslate _CXCplZeroEsq(<cConteudo>,<cCampo>)	=> ;
	_CXCplCpoEsq(<cConteudo>,<cCampo>,'0')

#xTranslate _CXCplCpoEsq(<cConteudo>,<cCampo>)	=> ;
	_CXCplCpoEsq(<cConteudo>,<cCampo>,Space(1))

#xTranslate _CXCplCpoEsq(<cConteudo>,<cCampo>,<cChar>)	=> ;
	Replicate(<cChar>,FWTamSX3(<cCampo>)\[1\]-Len(AllTrim(<cConteudo>)))+AllTrim(<cConteudo>)


//-- Pseudo-Função para completar com espaços a direita, sem truncar o conteúdo se for maior, evidencia erro se vier maior
//#xTranslate _CXCplCpoDir(<cConteudo>,<cCampo>)	=> ;
//	AllTrim(<cConteudo>)+Space(FWTamSX3(<cCampo>)\[1\]-Len(AllTrim(<cConteudo>)))

#xTranslate _CXCplCpoDir(<cConteudo>,<cCampo>)	=> ;
	_CXCplCpoDir(<cConteudo>,<cCampo>,Space(1))

#xTranslate _CXCplCpoDir(<cConteudo>,<cCampo>,<cChar>)	=> ;
	AllTrim(<cConteudo>)+Replicate(<cChar>,FWTamSX3(<cCampo>)\[1\]-Len(AllTrim(<cConteudo>)))


//-- Pseudo-Função para Extrair extensão do arquivo
#xTranslate _CxGetExt(<cTexto>) => ;
	Iif( (_nP:=Rat('.',<cTexto>))>0 , SubStr(<cTexto>,_nP+1) ,'')


#xTranslate _CXImpHora(<nHora>) => ;
	StrTran(StrZero(<nHora>,5,2),'.',':')


#xTranslate _CXDataExtenso(<dData>) => ;
	Day2Str(<dData>)+' de '+MesExtenso(<dData>)+' de '+Year2Str(<dData>)+'.' 	//-- Data extenso


#xTranslate _CXTransf(<xCont>,<cCampo>) => ;
	_CXTrf(<xCont>,<cCampo>)


#xTranslate _CXTrf(<xCont>,<cCampo>) => ;
	Trans(<xCont>,RTrim(FwGetSx3Cache(<cCampo>,'X3_PICTURE')))


#xTranslate _CXaDel(<aDados>,<nPos>) => ;
	aDel(@<aDados>,<nPos>);;
	aSize(@<aDados>,len(<aDados>)-1)


#xTranslate _CxAIns(<aDados>,<nPos>,<xValor>) => ;
	_CxAIns(<aDados>,<nPos>);;
	<aDados>\[<nPos>\]	:= <xValor>


#xTranslate _CxAIns(<aDados>,<nPos>) => ;
	aAdd(@<aDados>,NIL);;
	aIns(@<aDados>,<nPos>)


#xTranslate _CxFieldGet(<cCampo>) => ;
	FieldGet(FieldPos(<cCampo>))


#xTranslate _CxFieldPut(<cCampo>,<uConteudo>) => ;
	FieldPut(FieldPos(<cCampo>),<uConteudo>)


//-- Apaga tabela temporaria
#xTranslate  _CXClrTmp(<oArqTmp>) => ;
	If <oArqTmp> <> NIL ;;
		<oArqTmp>:Delete() ;;		//-- Apaga tabela temporaria
		FWFreeVar(<oArqTmp>) ;; 	//-- Destroi objeto
	EndIf


//-- Limpa objeto query
#xTranslate  _CXClrQry(<oQry>) => ;
	If <oQry> <> NIL ;;
		<oQry>:Destroy() ;;		//-- Chama o destrutor
		FWFreeVar(<oQry>) ;;  	//-- Destroi objeto
	EndIf


//-- Pseudo-Função para Impressão de um box vazado
#xTranslate _CXImpBox(<oRpt>,<nTop>,<nLeft>,<nBottom>,<nRight>[,<cPixel>])	=> ;
	<oRpt>:Line(<nTop>		,<nLeft>	,<nTop>		,<nRight>	,,<cPixel>)	;;
	<oRpt>:Line(<nTop>		,<nLeft>	,<nBottom>	,<nLeft>	,,<cPixel>)	;;
	<oRpt>:Line(<nBottom>	,<nLeft>	,<nBottom>	,<nRight>	,,<cPixel>)	;;
	<oRpt>:Line(<nTop>		,<nRight>	,<nBottom>	,<nRight>	,,<cPixel>)	;;


//-- Pseudo-Função para Impressão de um box preenchido com uma cor/brush
#xTranslate _CXImpBoxFill(<oRpt>,<nTop>,<nLeft>,<nBottom>,<nRight>,<oBrush>[,<cPixel>])	=> ;
	<oRpt>:FillRect({<nTop>,<nLeft>,<nBottom>,<nRight>},oBrush);;
	_CXImpBox(<oRpt>,<nTop>,<nLeft>,<nBottom>,<nRight>,<cPixel>)


//-- Pseudo-Função para cortar strings, se o terceiro argumento negativo corta no final
#xTranslate _CxSubStr(<cTexto>,[<nPIni>],[<nPFim>]) => ;
	SubStr(<cTexto>,<nPIni>,<nPFim>-<nPIni>+1+IIF(<nPFim><0,Len(<cTexto>),0))


//-- Pseudo-Função para cortar string, se o segundo argumento negativo corta no final
#xTranslate _CxLeft(<cTexto>,<nTam>) => ;
	Left(<cTexto>,<nTam>+IIF(<nTam><0,Len(<cTexto>),0))

	
#xTranslate _CXQryCount(<cQuery>[,<aBindParam>]) => ;
	MpSysExecScalar("SELECT Count(*) QTDREG FROM ( "+<cQuery>+" ) TEMP ",'QTDREG',<aBindParam>)


//-- Contagem de registro de tabela temporária, LastRec retorna recno, se apagar registros a contagem fica errada
//--- usar oTabTmp:GetTableNameForQuery() para obter o nome da tabela
#xTranslate _CXTabCount(<cNmTabTmp>) => ;
	MpSysExecScalar("SELECT Count(*) QTDREG FROM "+<cNmTabTmp>+" ",'QTDREG')


#xTranslate AnoMes(<dDate>)				=> Left(DtoS(<dDate>),6)	//-- Otimização
#xTranslate MesAno(<dDate>)				=> Left(DtoS(<dDate>),6)	//-- Otimização


#xTranslate  _CXConOut(<cMsg>) => ;
	LogMsg(	RetFileName(ProcSource())	;	//01 cFunc		//-- Mostra fonte da função chamadora!
		,	22 /*FAC_FRAME_*/			;	//02 nFacility
		,	6 /*SEV_INFORM_*/			;	//03 nSeverity
		,	1							;	//04 nVersao
		,	StrZero(ProcLine(),5)		;	//05 cMsgId		//-- Mostra linha da função chamadora!
		,	''							;	//06 cStrData
		,	ANSIToOEM(<cMsg>)			;	//07 cMsg
			)



#xTranslate _CXEhDic(<cTab>)	=> ;	//-- É dicionário
	( Left(AllTrim(<cTab>), 3)  + "," $ "SIX," .OR. Left(AllTrim(<cTab>), 2)  + "," $ "SX,XX,XA,XB," )


#xTranslate Decorrido => _CXDecorrido


#xTranslate _CXDecorrido(<nSeconds>) => ;
	PadL(LTrim(Str(Int((Seconds() - <nSeconds>)*1000))),10)


//-- Pseudo método para adicionar atributos em objetos Json, apenas para deixar a sintaxe mais clara
#xTranslate	 :_CXAddAtributo(<cAtributo>) => \[<cAtributo>\]	//-- PRECISA SER ESSA SINTAXE SENÃO O TRANSLATE SE PERDE


//-- Pseudo função para testar se um valor numérico está contido em uma lista de valores
#xTranslate _CXIF(<nVlr>):IN(<nVlrTeste,...>)	=> ;
	( aScan({<nVlrTeste>},<nVlr>) > 0 )


//-- Pseudo-Funções para salvar áreas
#xTranslate _CXGetAreas(<aTabelas>) => ;
	\( __aAreas := {}	,;
	aEval(<aTabelas>,{|x| aAdd(__aAreas,(x)->(FwGetArea())) })	,;	//-- Salva áreas
	Iif(Empty(Alias()),,aAdd(__aAreas,FwGetArea()))				,;	//-- Salva área atual se está aberta
	__aAreas \)


//-- Pseudo-Função para restauração de áreas
#xTranslate _CXRestAreas(<aAreas>) => ;
	aEval(<aAreas>,{|x| (x\[1\])->(FwRestArea(x)) })	;;	//-- Restaura áreas
	dbSelectArea(aTail(<aAreas>)\[1\])						//-- Restaura área atual (último)


//-- Pseudo-Função para posicionar / restaurar a posição da SM0
#xTranslate _CXPosSM0(<cFilPos>) => ;
	If cFilAnt \<\> <cFilPos>	;
	.Or. FwCodFil() \<\> <cFilPos>	;;
	;;
		cFilAnt	:= <cFilPos>	;;
		FWSM0Util():setSM0PositionBycFilAnt()	;;
		cFilAnt	:= FWCodFil()	;;	//-- Tratamento de erro
	EndIf

//-- Pseudo-Método para clonar um objeto Json (DEU ERRO EM ALGUNS CENÁRIOS ELE NÃO ENTENDE)
//#xTranslate <jOrig>:_CXCloneJson() => (__jRet := JsonObject():new() , __jRet:fromJson( <jOrig>:toJson() ) , __jRet)

//-- Pseudo-Função para clonar um objeto Json
#xTranslate _CXCloneJson(<jOrig>) => ;
	IIf\( ValType( <jOrig> ) == 'J' , (__jRet := JsonObject():new() , __jRet:fromJson( <jOrig>:toJson() ) , __jRet) , <jOrig> \)



//#############################################################################
//#############################################################################
//#############################################################################
//##################### Controles da régua de processamento ###################
//#############################################################################
//#############################################################################
//#############################################################################

#Define _nSteps_		200


#xTranslate _CXInicRegua() => ;
	SetPrvt('_nPasso,_nCont,_nQtdReg')	


#xTranslate __ProcRegua(<nQtRg>,<cFunc>) => ;
	_nCont	:= 0;;
	_nQtdReg:= <nQtRg>;;
	_nPasso	:= Ceiling(_nQtdReg/_nSteps_);;
	<cFunc>(Ceiling(_nQtdReg/_nPasso));;
	ProcessMessages()


#xTranslate __IncProc(<cTxtProc>,<cFunc>) => ;
	If (_nCont++ % _nPasso) == 0 ;;
		<cFunc>(<cTxtProc>+' - '+Transform(_nCont,'@E 999,999,999')+' / '+;
				LTrim(Transform(_nQtdReg,'@E 999,999,999'))+;
				' ('+LTrim(Transform(NoRound((_nCont/_nQtdReg)*100,0),'@E 999'))+' %)');;
		ProcessMessages();;
	EndIf


#xTranslate _CXProcRegua(<nQtRg>) => ;
	__ProcRegua(<nQtRg>,ProcRegua)


#xTranslate _CXIncProc(<cTxtProc>) => ;
	__IncProc(<cTxtProc>,IncProc)


#xTranslate _CXSetRegua(<nQtRg>) => ;
	__ProcRegua(<nQtRg>,SetRegua)


#xTranslate _CXIncRegua() => ;
	If (_nCont++ % _nPasso) == 0 ;;
		IncRegua();;
		ProcessMessages();;
	EndIf


//#############################################################################
//#############################################################################
//#############################################################################
//######################### TROCA DE FUNÇÕES PADRÃO ###########################
//#############################################################################
//#############################################################################
//#############################################################################

//-- MELHORIA EM ALGUMAS FUNÇÕES PADRÕES
#xTranslate IsInCallStack	=> FWIsInCallStack

#xTranslate PrefixoCpo		=> FwPrefixoCpo

#xTranslate inTransaction	=> inTransact

//-- Função de uso restrito que foi alterada para FW
#xTranslate PTInternal		=> FwPtInternal

#xTranslate WriteProfString	=> FwWriteProfString

#xTranslate CriaVar			=> FwCriaVar

#xTranslate InitPad			=> FwInitPad

//-- Otimizacao destas funcoes para executar diretamenta a funcao de interface
#xTranslate Alert			=> FwAlertWarning

#xTranslate ApMsgAlert		=> FwAlertWarning

#xTranslate MsgAlert		=> FwAlertWarning

#xTranslate ApMsgInfo		=> FwAlertInfo

#xTranslate MsgInfo			=> FwAlertInfo

#xTranslate ApMsgStop		=> FwAlertError

#xTranslate MsgStop			=> FwAlertError

#xTranslate ApMsgYesNo		=> FwAlertYesNo

#xTranslate MsgYesNo		=> FwAlertYesNo

#xTranslate ApMsgNoYes		=> FwAlertNoYes

#xTranslate MsgNoYes		=> FwAlertNoYes

#xTranslate RetSqlName		=> FWSX2Util():GetFile

#xTranslate X2Nome			=> FwSX2Util():GetX2Name
#xTranslate FwX2Nome		=> FwSX2Util():GetX2Name

#xTranslate NoAcento		=> FwNoAccent
#xTranslate FwNoAcento		=> FwNoAccent
#xTranslate MsDocument		=> MpDocument

#xTranslate GetArea			=> FwGetArea
#xTranslate RestArea		=> FwRestArea

#xTranslate TamSX3			=> FwTamSX3
#xTranslate	NoAcento		=> FwNoAccent
#xTranslate	FwNoAcento		=> FwNoAccent

#xTranslate	MsDocument		=> MpDocument
#xTranslate	MaBuildKey 		=> MpBuildKey
#xTranslate	MsDocGrv 		=> MPDocGrv
#xTranslate	MsDocLOK 		=> MPDocLOK
#xTranslate	MsFlPreview 	=> MPFlPreview
#xTranslate	MsDocRmvBar 	=> MpDocRmvBar
#xTranslate	MsRetPath 		=> MpRetPath
#xTranslate	MsDocPath 		=> MpDocPath
#xTranslate	MsRelation 		=> MpRelation
#xTranslate	MsDocOpen 		=> MPDocOpen
#xTranslate	MsDocCall 		=> MPDocCall
#xTranslate	MsDocArray 		=> MPDocArray
#xTranslate	MsDocExclui 	=> MPDocExclui
#xTranslate	MsDocLoclz 		=> MpDocLoclz
#xTranslate	MsDocView 		=> MpDocView

#xTranslate	Soma1 			=> FwSoma1

//-- Trocar a funcao Separa() padrao pela função de baixo nível StrTokArr2() se comporta examente como a função separa
#xTranslate Separa(<cTexto>) => ;
	StrTokArr2(<cTexto>,',',.F.)


//-- Troca função terceirizada pela função do framework/lib
#xTranslate Separa(<cTexto>,<cSeparador>[,<lPodenulo>]) => ;
	StrTokArr2(<cTexto>,<cSeparador>,<lPodenulo>)
	

#xTranslate MsgRun([<cText>],<cHeader>,<bAction>) => ;
	FWMsgRun(,<bAction>,<cHeader>,<cText>)

//-- Otimiza funções de controle de numeração --------------------------------
#xTranslate GetSX8Num	=> FwGetSXENum

#xTranslate GetSXENum	=> FwGetSXENum

#xTranslate SuperGetMV	=> FwSuperGetMV

//#############################################################################
//#############################################################################
//#############################################################################
//###################### CONSTANTES PARA RELATÓRIOS ###########################
//#############################################################################
//#############################################################################
//#############################################################################

//-- Alinhamentos relatório FWMSPrinter():SayAlign()
#DEFINE _ALIGN_H_LEFT0_		0
#DEFINE _ALIGN_H_RIGHT1_	1
#DEFINE _ALIGN_H_CENTER2_	2
#DEFINE _ALIGN_H_JUSTIF3_	3

#DEFINE _ALIGN_V_CENTER0_	0
#DEFINE _ALIGN_V_TOP1_		1
#DEFINE _ALIGN_V_BOTTOM2_	2

//-- Alinhamentos Excel FwPrinterXlsx()
#DEFINE _ALIGN_EX_H_LEFT1_		'1'
#DEFINE _ALIGN_EX_H_CENTER2_	'2'
#DEFINE _ALIGN_EX_H_RIGHT3_		'3'

#DEFINE _ALIGN_EX_V_TOP1_		'1'
#DEFINE _ALIGN_EX_V_BOTTOM2_	'2'
#DEFINE _ALIGN_EX_V_CENTER3_	'3'
