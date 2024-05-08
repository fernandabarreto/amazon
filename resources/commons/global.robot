*** Settings ***
Library    SeleniumLibrary



*** Keywords ***
Abrir navegador   
     Open Browser    https://extrajudicialhomologa.hml.cloud.poupex/   chrome
     Maximize Browser Window
     Set Selenium Speed   0.4s   

 Fechar navegador
    Set Selenium Speed   0.4s   
    Capture Page Screenshot
    Close Browser

*** Variables ***
${URL_EXTRAJUDICIAL}    https://extrajudicialhomologa.hml.cloud.poupex/
${NAVEGADOR_DO_TESTE}   chrome
${BUTTON_LOGIN_ENTRAR}    css:button[value='Entrar']
${BUTTON_SELECAO_MEUS_DADOS}    //span[contains(@class,'p-button-icon p-button-icon-right pi pi-chevron-down')]
${INPUT_CPF_DO_USUÁRIO}     id:cpf
${CPF_DO_ANALISTA}       71225919134
${CPF_DO_GERENTE}        01075947146
${CPF_DA_TERCERIZADA}    03485932108
${MENU_MEUS_DADOS}    (//span[contains(.,'Meus dados')])[1]
${PERFIL_DO_USUÁRIO_EXECUCAO_ANALISE}     //*[normalize-space()='Execução Análise']
${PERFIL_DO_USUÁRIO_GERENTE_DE_DIVISAO_EXTRAJUDICIAL}     //div[@class'font-inter'][contains(.,'Gerente de Divisão Extrajudicial')]
${PERFIL_DO_USUÁRIO_EXECUCAO_ALIENACAO_FIDUCIARIA}        //div[@class'font-inter'][contains(.,'Execução Alienação Fiduciária')]
${URL_F5}        https://hmlsso.poupex.com.br/my.policy
${MODULO_EXECUCAO_EXTRAJUDICIAL}    //span[@id='pr_id_6_label']
${MENU_CONTRATOS}       (//span[contains(.,'Contratos')])[1]  
${CONTRATOS_ENCONTRADOS}    //span[@class='text-blue-700'][contains(.,'Contratos encontrados')]
${INPUT_CONTRATO}    id:contrato  
${BUTTON_PESQUISAR}    //button[@label='Pesquisar'][contains(.,'Pesquisar')]
${BUTTON_DETALHAMENTO_DE_CONTRATO}    //span[contains(@class,'p-button-icon pi pi-pencil')]  

${MSG_ARQUIVO_ANEXADO}    Arquivo anexado com sucesso! 


