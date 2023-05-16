*** Settings ***
Resource    ../../resources/commons/global.robot
# Variables   ../../testresources/pageobjects/extrajudicialPO

Library    XML
Library    Screenshot
Library    Collections
Library    OperatingSystem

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


################### INSERIR O CPF GERENTE E TERCERIZADA ###############################################
Inserir o cpf do perfil gerente
    Wait Until Element Is Visible    ${INPUT_CPF_DO_USUÁRIO}
    Input Text                       ${INPUT_CPF_DO_USUÁRIO}         ${CPF_DO_GERENTE}
    Click Element                    ${BUTTON_LOGIN_ENTRAR}  

Inserir o cpf do perfil da terceirizada
    Wait Until Element Is Visible    ${INPUT_CPF_DO_USUÁRIO}
    Input Text                       ${INPUT_CPF_DO_USUÁRIO}         ${CPF_DA_TERCERIZADA} 
    Click Element                    ${BUTTON_LOGIN_ENTRAR} 

######################### CT02 ######################################################

Acionar o botão de seleção
    Click Element                    ${BUTTON_SELECAO_MEUS_DADOS} 

Acionar o item Meus Dados
    Click Element                    ${MENU_MEUS_DADOS} 

Visualizar o nome do perfil Execução Análise
    Click Element                    ${PERFIL_DO_USUÁRIO_EXECUCAO_ANALISE}  

######################## PERFIL GERENTE E TERCERIZADA ######################

Visualizar o nome do perfil "Gerente de Divisão Extrajudicial"
    Click Element                    ${PERFIL_DO_USUÁRIO_GERENTE_DE_DIVISAO_EXTRAJUDICIAL}

Visualizar o nome do perfil "Execução Alienação Fiduciária"
    Click Element                    ${PERFIL_DO_USUÁRIO_EXECUCAO_ALIENACAO_FIDUCIARIA}

######################## CT03 OU 04 ######################

Acessar o módulo Execução Extrajudicial
    Wait Until Element Is Visible   ${MODULO_EXECUCAO_EXTRAJUDICIAL}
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

Incluir filial POUPEX  
    Click Element    //span[contains(.,'Todas as filiais')]   
    Click Element    //span[text()="Poupex"]

Visualizar pesquisar por filial POUPEX
   Page Should Contain Image        (//img[@alt='Logo Poupex'])[1]
   Page Should Not Contain Image    (//img[@alt='Logo FHE'])[1]

Incluir filial FHE
    Click Element    //span[contains(.,'Todas as filiais')]   
    Click Element    //span[text()="FHE"]
    

Visualizar pesquisar por filial FHE
    Page Should Contain Image       (//img[@alt='Logo FHE'])[1]
    Page Should Not Contain Image   (//img[@alt='Logo Poupex'])[1] 

######################### CT012 ####################################################
Incluir filial FHE/POUPEX
    Click Element    //span[contains(.,'Todas as filiais')]   
    Click Element    //span[text()="FHE/POUPEX"]
    ${FILIAL_FHE_POUPEX}    Set Variable    FHE/POUPEX
    Set Suite Variable    ${FILIAL_FHE_POUPEX}  
Visualizar pesquisar por filial FHE/POUPEX
    
    Page Should Contain Image    (//img[@alt='Logo Poupex'])[1]
    Page Should Contain Image    (//img[@alt='Logo FHE'])[1]

    IF    "${FILIAL_FHE_POUPEX}"=="FHE/POUPEX"
        # Get Element    so//*[@id="pr_id_7-table"]/tbody/tr[1]/td[5]/divurce
       SeleniumLibrary.Page Should Contain Image    so//*[@id="pr_id_7-table"]/tbody/tr[1]/td[5]/divurce    FHE
       SeleniumLibrary.Element Should Contain    so//*[@id="pr_id_7-table"]/tbody/tr[1]/td[5]/divurce    POUPEX
    ELSE
        Log To Console    Não é FHE/POUPEX
    END


######################### CT013 ####################################################
Incluir Situação Especial Execução Extrajudicial
    Click Element    //span[contains(.,'Todas as situações')]  
    Click Element    (//span[contains(.,'Execução Extrajudicial')])[2]

Visualizar pesquisar por Situação Especial Execução Extrajudicial
    Wait Until Element Contains    (//span[@class='text-xs'][contains(.,'Execução Extrajudicial')])[1]    Execução Extrajudicial    
    
######################### CT014 ####################################################     
Incluir Situação Especial Execução Alienação Fiduciária
    Click Element    //span[contains(.,'Todas as situações')]  
    Click Element    (//span[contains(.,'Execução Alienação Fiduciária')])[1]
Visualizar pesquisar por Situação Especial Execução Alienação Fiduciária
    Wait Until Element Contains    (//td[contains(.,'Situação EspecialExecução Alienação Fiduciária')])[1]    Execução Alienação Fiduciária
    
######################### CT015 ####################################################  

#SITUAÇÃO OUTROS

######################### CT016 ####################################################  
Incluir Status do contrato Em análise
    Click Element    //span[contains(.,'Todos os status')]
    Click Element    (//span[contains(.,'Em análise')])[1]
Visualizar pesquisar por Status do Contrato na opção Em análise
    Wait Until Element Contains    (//span[contains(.,'Em análise')])[2]    Em análise  

######################### CT017 ####################################################  
Incluir Status do contrato Em andamento
    Click Element    //span[contains(.,'Todos os status')]
    Click Element   (//span[contains(.,'Em andamento')])[1]

Visualizar pesquisar por Status do Contrato na opção Em andamento    
    Wait Until Element Contains    (//span[contains(.,'Em andamento')])[2]    Em andamento  

######################### CT018 ####################################################
Incluir Status do contrato Em aprovação
    Click Element    //span[contains(.,'Todos os status')]
    Click Element   (//span[contains(.,'Em aprovação')])[1]

Visualizar pesquisar por Status do Contrato na opção Em aprovação
    Wait Until Element Contains    (//span[contains(.,'Em aprovação')])[2]    Em aprovação 

######################### CT019 ####################################################
Incluir Status do contrato Aprovado
    Click Element    //span[contains(.,'Todos os status')]
    Click Element    (//span[contains(.,'Aprovado')])[1]
 Visualizar pesquisar por Status do Contrato na opção Aprovado
    Wait Until Element Contains    (//span[contains(.,'Aprovado')])[2]    Aprovado

######################### CT020 ####################################################
Incluir Status do contrato Indeferido
    Click Element                  //span[contains(.,'Todos os status')]
    Scroll Element Into View       //span[contains(.,'Todos os status')]
    Click Element                  (//span[contains(.,'Indeferido')])[1]
Visualizar pesquisar por Status do Contrato na opção Indeferido
    Wait Until Element Contains    (//span[contains(.,'Indeferido')])[2]   Indeferido

######################### CT021 ####################################################
Validar o campo DADOS DO CLIENTE
    Click Element                  (//span[contains(.,'Dados do Cliente')])[2]
    Wait Until Element Contains    (//div[contains(.,'Dados do cliente')])[7]   DADOS DO CLIENTE

Validar todos os campos do DADOS DO CLIENTE
    Wait Until Element Contains    (//label[contains(.,'Nome')])[1]         NOME
    Wait Until Element Contains    //label[contains(.,'CPF/CNPJ')]          CPF/CNPJ
    Wait Until Element Contains    //label[contains(.,'Gênero')]            GÊNERO
    Wait Until Element Contains    //label[contains(.,'E-mail')]            E-MAIL
    Wait Until Element Contains    //label[contains(.,'Dt. Nascimento')]    DT. NASCIMENTO
    Wait Until Element Contains    //label[contains(.,'Telefone')]          TELEFONE
    Wait Until Element Contains    //label[contains(.,'Tel. Celular')]      TEL. CELULAR
    Wait Until Element Contains    //label[contains(.,'Tel. Comercial')]    TEL. COMERCIAL 
    Wait Until Element Contains    //label[contains(.,'% Parti.')]          % PARTI

######################### CT022 ####################################################
Validar o campo DADOS CONTRATUAIS
    Click Element                  (//span[contains(.,'Dados Contratuais')])[2]
    Wait Until Element Contains    (//div[contains(.,'Dados Contratuais')])[11]  DADOS CONTRATUAIS

Validar todos os campos do DADOS CONTRATUAIS 
    Wait Until Element Contains    //label[contains(.,'Valor financiado')]    VALOR FINANCIADO
    Wait Until Element Contains    //label[contains(.,'Plano')]               PLANO
    Wait Until Element Contains    //label[contains(.,'Sd. Moeda')]           SD. MOEDA
    Wait Until Element Contains    //label[contains(.,'Prazo')]               PRAZO
    Wait Until Element Contains    //label[contains(.,'Data Contrato')]       DATA CONTRATO
    Wait Until Element Contains    //label[contains(.,'Taxa Juros')]          TAXA JUROS
    Wait Until Element Contains    //label[contains(.,'Reajuste')]            REAJUSTE
    Wait Until Element Contains    //label[contains(.,'Remanescente')]        REMANESCENTE
   
######################### CT023 ####################################################
Validar o campo DADOS FINANCEIROS A RENEGOCIAR
    Click Element                  (//span[contains(.,'Dados Financeiros a Renegociar')])[2]
    Wait Until Element Contains    (//div[contains(.,'Dados Financeiros a Renegociar')])[9]  DADOS FINANCEIROS A RENEGOCIAR
Validar todos os campos do DADOS FINANCEIROS A RENEGOCIAR
    Wait Until Element Contains    //label[contains(.,'Data de Referência')]      DATA DE REFERÊNCIA
    Wait Until Element Contains    //label[contains(.,'Saldo Devedor Teórico')]   SALDO DEVEDOR TEÓRICO
    Wait Until Element Contains    //label[contains(.,'Correção pro rata')]       CORREÇÃO PRO RATA
    Wait Until Element Contains    //label[contains(.,'Juros pro rata')]         JUROS PRO RATA
    Wait Until Element Contains    //label[contains(.,'FGTS')]                    FGTS
    Wait Until Element Contains    //label[contains(.,'Sub-total')]               SUB-TOTAL
    Wait Until Element Contains    //label[contains(.,'Total atraso')]            TOTAL ATRASO
    Wait Until Element Contains    //label[contains(.,'Total da dívida')]        TOTAL DA DÍVIDA
    Wait Until Element Contains    //label[contains(.,'Qtde. atraso')]            QTDE. ATRASO
    Wait Until Element Contains    //label[contains(.,'Dias atraso')]             DIAS ATRASO

######################### CT024 ####################################################
Validar o campo ENDEREÇO DE AVISO
    Click Element                  //small[contains(.,'CONTRATO')]
    Scroll Element Into View       //small[contains(.,'CONTRATO')]
    Click Element                  (//span[contains(.,'Endereço Aviso')])[2] 
    Wait Until Element Contains    (//div[contains(.,'Endereço de Aviso')])[7]    ENDEREÇO DE AVISO

Validar todos os campos do ENDEREÇO DE AVISO
    Wait Until Element Contains    (//label[contains(.,'Logradouro')])[1]    LOGRADOURO
    Wait Until Element Contains    (//label[contains(.,'Cidade')])[1]        CIDADE
    Wait Until Element Contains    (//label[contains(.,'Bairro')])[1]        BAIRRO
    Wait Until Element Contains    (//label[contains(.,'CEP')])[1]           CEP
    Wait Until Element Contains    (//label[contains(.,'UF')])[1]            UF

######################### CT025 ####################################################
Validar o campo ENDEREÇO DO IMÓVEL
    Click Element                  //small[contains(.,'CONTRATO')]
    Scroll Element Into View       //small[contains(.,'CONTRATO')]
    Click Element                  (//span[contains(.,'Endereço Imóvel')])[2]
    Wait Until Element Contains    (//div[contains(.,'Endereço do Imóvel')])[7]   ENDEREÇO DO IMÓVEL
Validar todos os campos do ENDEREÇO DO IMÓVEL
    Wait Until Element Contains    (//label[contains(.,'Logradouro')])[2]    LOGRADOURO
    Wait Until Element Contains    (//label[contains(.,'Cidade')])[2]        CIDADE
    Wait Until Element Contains    (//label[contains(.,'Bairro')])[2]        BAIRRO
    Wait Until Element Contains    (//label[contains(.,'CEP')])[2]           CEP
    Wait Until Element Contains    (//label[contains(.,'UF')])[2]            UF

######################### CT026 ####################################################
Validar o campo VARIÁVEIS DE RISCO
    Click Element                  //small[contains(.,'CONTRATO')]
    Scroll Element Into View       //small[contains(.,'CONTRATO')]
    Click Element                  (//span[contains(.,'Variáveis de Risco')])[2]
    Wait Until Element Contains    (//div[contains(.,'Variáveis de Risco')])[9]    VARIÁVEIS DE RISCO

Validar todos os campos do VARIÁVEIS DE RISCO
    Wait Until Element Contains    //label[contains(.,'Nível de Risco')]       NÍVEL DE RISCO
    Wait Until Element Contains    //label[contains(.,'Valor da RA')]          VALOR DA RA
    Wait Until Element Contains    //label[contains(.,'Valor da Provisão')]    VALOR DA PROVISÃO
    Wait Until Element Contains    //label[contains(.,'Valor da PDD')]         VALOR DA PDD
    Wait Until Element Contains    //label[contains(.,'Desequilibrado')]       DESEQUILIBRADO


######################### CT027 ####################################################
Validar o campo DADOS DO CARTÓRIO
    Click Element                  //small[contains(.,'CONTRATO')]
    Scroll Element Into View       //small[contains(.,'CONTRATO')]
    Click Element                  (//span[contains(.,'Dados do Cartório')])[2]
    Wait Until Element Contains    (//div[contains(.,'Dados do Cartório')])[9]   DADOS DO CARTÓRIO

Validar todos os campos do DADOS DO CARTÓRIO
    Wait Until Element Contains    (//label[@class='block'])[2]    CÓD. CARTÓRIO (CNS)
    Wait Until Element Contains    (//label[@class='block'])[3]    NOME CARTÓRIO
    Wait Until Element Contains    (//label[@class='block'])[4]    UF CARTÓRIO
    Wait Until Element Contains    (//label[@class='block'])[5]    MATRÍCULA

######################### CT028 ####################################################
Validar o campo ANEXOS
    Wait Until Element Contains    //small[contains(.,'CONTRATO')]  5
    Click Element                  //small[contains(.,'CONTRATO')]
#    Scroll Element Into View       //small[contains(.,'CONTRATO')]
#    Click Element                  (//span[contains(.,'Anexos')])[2]
#    Wait Until Element Contains    (//div[contains(.,'Anexos')])[9]    ANEXOS

Validar todos os campos do ANEXOS  
    Wait Until Element Contains    //td[contains(.,'Contrato Registrado')]        Contrato Registrado
    Wait Until Element Contains    (//td[contains(.,'Ficha de Matrícula')])[1]    Ficha de Matrícula
    Wait Until Element Contains    //td[contains(.,'Ficha Matrícula Garagem')]    Ficha Matrícula Garagem
    Wait Until Element Contains    //td[contains(.,'Planilha de Débito')]         Planilha de Débito
    Wait Until Element Contains    //td[contains(.,'Laudo de Avaliação')]         Laudo de Avaliação


######################### CT029 ####################################################
Validar o campo SITUAÇÕES ESPECIAIS
    Click Element                  //small[contains(.,'CONTRATO')]
    Scroll Element Into View       //small[contains(.,'CONTRATO')]
    Click Element                  //span[@class='text-sm'][contains(.,'Situações Especiais')]
    Wait Until Element Contains    (//div[contains(.,'Situações Especiais')])[9]   SITUAÇÕES ESPECIAIS
    
######################### CT030 ####################################################
Validar o campo PARTICIPANTES
    Click Element                  //small[contains(.,'CONTRATO')]
    Scroll Element Into View       //small[contains(.,'CONTRATO')]
    Click Element                  (//span[contains(.,'Participantes')])[2]
    Wait Until Element Contains    (//div[contains(.,'Participantes')])[9]    PARTICIPANTES
Validar todos os campos do PARTICIPANTES
    Wait Until Element Contains    //th[contains(.,'CPF/CNPJ')]          CPF/CNPJ
    Wait Until Element Contains    //th[contains(.,'Nome')]              Nome
    Wait Until Element Contains    //th[contains(.,'Dt. Nascimento')]    Dt. Nascimento
    Wait Until Element Contains    //th[contains(.,'Tipo')]              Tipo
    Wait Until Element Contains    //th[contains(.,'% Parti.')]           % Parti.

######################### CT031 ####################################################
Validar o campo HISTÓRICO
    Click Element                  //small[contains(.,'CONTRATO')]
    Scroll Element Into View       //small[contains(.,'CONTRATO')]
    Click Element                  //span[@class='text-sm'][contains(.,'Histórico')]
    Wait Until Element Contains    (//div[contains(.,'Histórico')])[9]   HISTÓRICO

Validar todos os campos do HISTÓRICO
    Wait Until Element Contains    //th[contains(.,'Data')]   Data
    Wait Until Element Contains    //th[contains(.,'Ação')]    Ação    
    Wait Until Element Contains    //th[contains(.,'Autor')]   Autor

######################### CT032 ###################################################
Clicar no botão importar do anexo Contrato Registrado
    Run Keyword And Ignore Error    Scroll Element Into View          xpath=//span[@class='fa fa-file mr-2'][contains(.,'Anexos')]
    Sleep    2
    Click Element                      //*[@id='pr_id_10-table']/tbody/tr[1]/td[2]/button[2]/span[2]
    Sleep    2
    
Clicar no botão Selecionar em Contrato Registrado
    Click Element                   //*[@id="pr_id_10-table"]/tbody/tr[2]/td[2]/button[2]
    Capture Page Screenshot
    Sleep    2
Anexar arquivo contrato registrado
    ${ANEXO_MENOR_20MB}   Normalize Path  ${CURDIR}${/}..${/}..${/}resources${/}files${/}Teste.pdf
    Log To Console     ${ANEXO_MENOR_20MB}
   
    Choose File    css=[type='file']     ${ANEXO_MENOR_20MB}
    Sleep  4
    Click Element    //*[@id='anexos']/p-dialog/div/div/div[2]/form/div/div[1]/div/div[2]/div[2]/button/span[2]                     
    Sleep  2
Visualizar Arquivo anexado com sucesso!
    Page Should Contain             ${MSG_ARQUIVO_ANEXADO}
    
######################### CT033 ###################################################
# Anexar todos os anexos obrigatórios
#     ###Contrato Registrado###
#     Clicar no botão importar do anexo Contrato Registrado           
#     Clicar no botão Selecionar em Contrato Registrado
#     Anexar arquivo contrato registrado
#     # Visualizar Arquivo anexado com sucesso!
#     Sleep    3

# #     #####Ficha de Matrícula#######
#     Run Keyword And Ignore Error    Scroll Element Into View          xpath=//span[@class='fa fa-file mr-2'][contains(.,'Anexos')]
#     Click Element                      (//span[contains(.,'Importar')])[2]
#     Sleep    4
    
#     Click Element                   //span[@class='p-button-label'][contains(.,'Selecione')]
#     Capture Page Screenshot
#     Sleep    4

#     ${ANEXO_MENOR_20MB}   Normalize Path  ${CURDIR}${/}..${/}..${/}resources${/}files${/}Teste.pdf
#     Log To Console     ${ANEXO_MENOR_20MB}
   
#     Choose File    css=[type='file']     ${ANEXO_MENOR_20MB}
#     Sleep  4
#     Click Element    (//span[contains(.,'Importar')])[7]
#     # Visualizar Arquivo anexado com sucesso!                   
#     Sleep  2
    
     
# #     #####Planilha de Débito #######
#     Run Keyword And Ignore Error    Scroll Element Into View          xpath=//span[@class='fa fa-file mr-2'][contains(.,'Anexos')]
#     Click Element                      (//span[contains(.,'Importar')])[4]
#     Sleep    2
    
#     Click Element                   //span[@class='p-button-label'][contains(.,'Selecione')]
#     Capture Page Screenshot
#     Sleep    2

#     ${ANEXO_MENOR_20MB}   Normalize Path  ${CURDIR}${/}..${/}..${/}resources${/}files${/}Teste.pdf
#     Log To Console     ${ANEXO_MENOR_20MB}
   
#     Choose File    css=[type='file']     ${ANEXO_MENOR_20MB}
#     Sleep  4
#     Click Element    (//button[contains(.,'Importar')])[6]  
#     # Visualizar Arquivo anexado com sucesso!                   
#     Sleep  2
    
# Visualizar Arquivo anexado com sucesso!
#     Page Should Contain             ${MSG_ARQUIVO_ANEXADO}

############################# PARAMETRIZAÇÃO DE CUSTAS ########################

# Clicar em Custas
#     Click Element    (//span[contains(.,'Custas')])[1]
# Validar tela de parametrização de Custas
#     Location Should Be    https://extrajudicialhomologa.hml.cloud.poupex/execucao-extra-judicial/custas

# Validar as 8 custas cadastradas automaticamente
#     Page Should Contain    8 Custa(s) encontrada(s)
#     Page Should Contain    Ficha de Matrícula
#     Page Should Contain    Intimação Cartorária
#     Page Should Contain    Consolidação
#     Page Should Contain    Edital Único (Alienação)
#     Page Should Contain    Edital 1º Leilão
#     Page Should Contain    Edital 2º Leilão
#     Page Should Contain    Serviço Cob./Exec. Extraj.
#     Page Should Contain    Outras Despesas

# ######## CT03X - Visualizar o cadastro de nova CUSTAS#####################
# Clicar no botão Nova custa
#     Click Button    //span[@class='p-button-label'][contains(.,'Nova custa')]
    



    



    

    

    
     





    

