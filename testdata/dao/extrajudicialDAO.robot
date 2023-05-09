*** Settings ***
Resource    ../../resources/commons/global.robot

Library    XML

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
    ${CONTRATO}    Get Text   (//span[@class='tabular text-xs font-semibold'])[1]  
    Set Suite Variable    ${CONTRATO}
    Log     ${CONTRATO}
       
Incluir número de contrato
    ${CONTRATO}    Get Text   (//span[@class='tabular text-xs font-semibold'])[1]  
    Set Suite Variable        ${CONTRATO}
    Log                       ${CONTRATO}
    Click Element             id:contrato
    Input Text                id:contrato         ${CONTRATO}
Clicar no botão pesquisar
    Click Element    ${BUTTON_PESQUISAR} 
                       
Visualizar pesquisa por número de contrato
    Wait Until Element Contains    (//span[@class='tabular text-xs font-semibold'])    ${CONTRATO}
    Log     ${CONTRATO}

Clicar no botão de seleção de contrato
    Click Element    ${BUTTON_DETALHAMENTO_DE_CONTRATO} 

Visualizar o detalhamento do contrato
    Sleep    2
    Page Should Contain    ${CONTRATO} 
    ${DETALHAMENTO_CONTRATO}    Get Text    (//span[@class='p-menuitem-text ng-star-inserted'])[19]
    Log    ${DETALHAMENTO_CONTRATO}  
    Log    ${CONTRATO} 
    Should Be Equal     ${CONTRATO}    ${DETALHAMENTO_CONTRATO}  
    
Validar os filtros de pesquisa
    Page Should Contain Element    id:contrato
    Page Should Contain    Nome do Participante
    Page Should Contain    CPF/CNPJ
    Page Should Contain    Filial
    Page Should Contain    Situação Especial
    Page Should Contain    Status do Contrato

Validar as colunas do resultado da pesquisa
    Page Should Contain    Contrato
    Page Should Contain    CPF/CNPJ
    Page Should Contain    Cliente 
    Page Should Contain    Tipo 
    Page Should Contain    Filial 
    Page Should Contain    Situação Especial 
    Page Should Contain    Status 

Incluir nome do cliente
    ${PESQUISA_NOME_CLIENTE}    Get Text   (//td[@class='ng-star-inserted'])[2]
    Set Suite Variable          ${PESQUISA_NOME_CLIENTE} 
    Log                         ${PESQUISA_NOME_CLIENTE} 
    Click Element               id:nomeParticipante
    Input Text                  id:nomeParticipante         ${PESQUISA_NOME_CLIENTE} 
    
Visualizar pesquisar por nome de cliente
    Wait Until Element Contains    (//td[@class='ng-star-inserted'])[2]    ${PESQUISA_NOME_CLIENTE} 
    Log     ${PESQUISA_NOME_CLIENTE}

Incluir CPF do cliente
    ${PESQUISA_CPF_CLIENTE}    Get Text   (//span[@class='tabular text-xs'])[1]
    Set Suite Variable         ${PESQUISA_CPF_CLIENTE}
    Log                        ${PESQUISA_CPF_CLIENTE}
    Click Element              id:cpfCnpj
    Input Text                 id:cpfCnpj         ${PESQUISA_CPF_CLIENTE}

Visualizar pesquisar por CPF do cliente
    Wait Until Element Contains    (//span[@class='tabular text-xs'])[1]    ${PESQUISA_CPF_CLIENTE}
    Log     ${PESQUISA_CPF_CLIENTE} 

# Incluir filial POUPEX  
#     Click Element       //span[contains(.,'Todas as filiais')]                      
#     Select Checkbox    (//div[contains(.,'Poupex')])[7]
    
# Visualizar pesquisar por filial POUPEX
#     Wait Until Element Contains    @FindBy(xpath = "(//img[contains(@src,'barra.png')])[2]")    POUPEX

    


    

    
     





    

