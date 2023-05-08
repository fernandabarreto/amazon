*** Settings ***
Resource    ../../resources/commons/global.robot


*** Keywords ***
 Validar URL
     Sleep    3
     Location Should Be                ${URL_F5}
 Inserir o cpf do perfil analista
    #Wait Until Element Is Visible    ${INPUT_CPF_DO_USUÁRIO}
    Input Text                       ${INPUT_CPF_DO_USUÁRIO}         ${CPF_DO_ANALISTA}
    Click Element                   ${BUTTON_LOGIN_ENTRAR}  

Validar o acesso
    Sleep    5
    Location Should Be    https://extrajudicialhomologa.hml.cloud.poupex/execucao-extra-judicial

Inserir o cpf do perfil gerente
    Wait Until Element Is Visible    ${INPUT_CPF_DO_USUÁRIO}
    Input Text                       ${INPUT_CPF_DO_USUÁRIO}         ${CPF_DO_GERENTE}
    Click Element                    ${BUTTON_LOGIN_ENTRAR}  

Inserir o cpf do perfil da terceirizada
    Wait Until Element Is Visible    ${INPUT_CPF_DO_USUÁRIO}
    Input Text                       ${INPUT_CPF_DO_USUÁRIO}         ${CPF_DA_TERCERIZADA} 
    Click Element                    ${BUTTON_LOGIN_ENTRAR} 

Acionar o botão de seleção
    Click Element                    ${BUTTON_SELECAO_MEUS_DADOS} 

Acionar o item "Meus Dados"
    Click Element                    ${MENU_MEUS_DADOS} 

Visualizar o nome do perfil "Execução Análise"
    Click Element                    ${PERFIL_DO_USUÁRIO_EXECUCAO_ANALISE}  

Visualizar o nome do perfil "Gerente de Divisão Extrajudicial"
    Click Element                    ${PERFIL_DO_USUÁRIO_GERENTE_DE_DIVISAO_EXTRAJUDICIAL}

Visualizar o nome do perfil "Execução Alienação Fiduciária"
    Click Element                    ${PERFIL_DO_USUÁRIO_EXECUCAO_ALIENACAO_FIDUCIARIA}

Acessar o módulo Execução Extrajudicial
    Sleep    3
    Click Element                   ${MODULO_EXECUCAO_EXTRAJUDICIAL}
    Click Element                   ${MODULO_EXECUCAO_EXTRAJUDICIAL}

Clicar no módulo Contratos
    Click Element                  ${MENU_CONTRATOS}

Visualizar a lista de contratos
    Wait Until Element Is Visible    ${CONTRATOS_ENCONTRADOS}

    
     





    

