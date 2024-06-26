*** Settings ***
Resource    ../../resources/commons/global.robot
Variables   ../../testresource/pageobjects/extrajudicial_po.py
Variables   ../../resources/commons/properties.py
Library    OperatingSystem
Library    String
Library    XML
Library    Screenshot
Library    Collections
Library    OperatingSystem

*** Keywords ***
validar dados perfil
    [Arguments]    ${dados}
    Run Keyword If    '${dados}' == 'Execução Análise'                 dados Execução Análise
    Run Keyword If    '${dados}' == 'Gerente Divisão Extrajudicial'    dados Gerente
    Run Keyword If    '${dados}' == 'Execução Alienação Fiduciária'    dados Terceirizada

dados Execução Análise
    ${validaNome}                  Get Text           ${meusDados.nome}
    ${validaCpf}                   Get Text           ${meusDados.cpf}
    ${validaEmail}                 Get Text           ${meusDados.email}
    ${validaPerfil}                Get Text           ${meusDados.perfil}
    ${validaUta}                   Get Text           ${meusDados.uta}
    Should Be Equal As Strings     ${validaNome}      ALYSSON Vicuna de Oliveira
    Should Be Equal As Strings     ${validaCpf}       712.259.191-34
    Should Be Equal As Strings     ${validaEmail}     alysson.oliveira@poupex.com.br
    Should Be Equal As Strings     ${validaPerfil}    Execução Análise
    Should Be Equal As Strings     ${validaUta}       GESIT

dados Gerente
    ${validaNome}                  Get Text           ${meusDados.nome}
    ${validaCpf}                   Get Text           ${meusDados.cpf}
    ${validaEmail}                 Get Text           ${meusDados.email}
    ${validaPerfil}                Get Text           ${meusDados.perfil}
    ${validaUta}                   Get Text           ${meusDados.uta}
    Should Be Equal As Strings     ${validaNome}      LEANDRO do Nascimento Teles
    Should Be Equal As Strings     ${validaCpf}       010.759.471-46
    Should Be Equal As Strings     ${validaEmail}     leandro.teles@poupex.com.br
    Should Be Equal As Strings     ${validaPerfil}    Gerente de Divisão Extrajudicial
    Should Be Equal As Strings     ${validaUta}       GESIT

dados Terceirizada
    ${validaNome}                  Get Text           ${meusDados.nome}
    ${validaCpf}                   Get Text           ${meusDados.cpf}
    ${validaEmail}                 Get Text           ${meusDados.email}
    ${validaPerfil}                Get Text           ${meusDados.perfil}
    ${validaUta}                   Get Text           ${meusDados.uta}
    Should Be Equal As Strings     ${validaNome}      ESTEFANO Senhor Ferreira
    Should Be Equal As Strings     ${validaCpf}       034.859.321-08
    Should Be Equal As Strings     ${validaEmail}     estefano.ferreira@poupex.com.br
    Should Be Equal As Strings     ${validaPerfil}    Execução Alienação Fiduciária
    Should Be Equal As Strings     ${validaUta}       GESIT

clicar no botão
    [Arguments]    ${botao}
    Run Keyword If    '${botao}' == 'Pesquisar'    Click Button    Pesquisar
    Run Keyword If    '${botao}' == 'Limpar'       Click Button    Limpar

filtrar pelo campo
    [Arguments]    ${filtro}
    Run Keyword If    '${filtro}' == 'CONTRATO'                 filtrar numero contrato
    Run Keyword If    '${filtro}' == 'NOME_DO_PARTICIPANTE'     filtrar nome participante
    Run Keyword If    '${filtro}' == 'CPF_CNPJ'                 filtrar cpf_cnpj

filtrar pela combo
    [Arguments]    ${filtro_combo}
    Run Keyword If    '${filtro_combo}' == 'FILIAL'          Click Element    ${filtro.combo_filial}
    Run Keyword If    '${filtro_combo}' == 'SIT_ESPECIAL'    Click Element    ${filtro.combo_sit_especial}
    Run Keyword If    '${filtro_combo}' == 'STATUS'          Click Element    ${filtro.combo_status}

selecionar opcao   
    [Arguments]    ${opcao}
    Set Suite Variable    ${opcao}
    Run Keyword If    '${opcao}' == 'Poupex'                                     Click Element    //span[text()="Poupex"]
    Run Keyword If    '${opcao}' == 'FHE'                                        Click Element    //span[text()="FHE"]
    Run Keyword If    '${opcao}' == 'FHE/POUPEX'                                 Click Element    //span[text()="FHE/POUPEX"]
    Run Keyword If    '${opcao}' == 'Pré-Execução'                               Click Element    ${combo_sit_especial.pre_execucao}
    Run Keyword If    '${opcao}' == 'Execução Alienação Fiduciária - FHE'        Click Element    ${combo_sit_especial.alienacao_fhe}
    Run Keyword If    '${opcao}' == 'Execução Alienação Fiduciária - POUPEX'     Click Element    ${combo_sit_especial.alienacao_poupex}

selecionar opcao status  
    [Arguments]    ${opcao_status}
    Set Suite Variable    ${opcao_status}
    Run Keyword If    '${opcao_status}' == 'Em análise'                          Click Element    ${combo_status.em_analise}
    Run Keyword If    '${opcao_status}' == 'Em andamento'                        Click Element    ${combo_status.em_andamento}
    # Run Keyword If    '${opcao_status}' == 'Em aprovação'                        Click Element    ${combo_status.em_aprovacao}
    # Run Keyword If    '${opcao_status}' == 'Aprovado'                            Click Element    ${combo_status.aprovado}
    # Run Keyword If    '${opcao_status}' == 'Indeferido'                          Click Element    ${combo_status.indeferido}

filtrar numero contrato
    Wait Until Element Is Visible    //*[@class="dt-card"]
    ${CONTRATO}    Get Text          (//span[@class='tabular text-xs font-semibold'])[2]
    Set Suite Variable               ${CONTRATO}
    Log                              ${CONTRATO}
    Input Text                       ${filtro.contrato}    ${CONTRATO}

filtrar nome participante
    Wait Until Element Is Visible    //*[@class="dt-card"]
    ${NOME}    Get Text              (//td[@class='ng-star-inserted'])[2]
    Set Suite Variable               ${NOME} 
    Log                              ${NOME} 
    Input Text                       ${filtro.nome_participante}    ${NOME} 

filtrar cpf_cnpj
    Wait Until Element Is Visible    //*[@class="dt-card"]
    ${CPF_CNPJ}    Get Text          (//td[@class='ng-star-inserted'])[1]
    Set Suite Variable               ${CPF_CNPJ} 
    Log                              ${CPF_CNPJ} 
    Input Text                       ${filtro.cpf_cnpj}    ${CPF_CNPJ} 

resultado da pesquisa
    [Arguments]    ${coluna}
    Run Keyword If    '${coluna}' == 'CONTRATO'                validar pesquisa contrato
    Run Keyword If    '${coluna}' == 'NOME_DO_PARTICIPANTE'    validar pesquisa nome participante
    Run Keyword If    '${coluna}' == 'CPF_CNPJ'                validar pesquisa cpf_cnpj

resultado da pesquisa combo
    [Arguments]    ${coluna}    ${opcao}
    Sleep    1s
    Run Keyword If    '${coluna}' == 'FILIAL'                  validar pesquisa filial               ${opcao}
    Run Keyword If    '${coluna}' == 'SIT_ESPECIAL'            validar pesquisa situacao especial    ${opcao}
    Run Keyword If    '${coluna}' == 'STATUS'                  validar pesquisa status               ${opcao}

resultado da pesquisa combo status
    [Arguments]    ${coluna}    ${opcao_status}
    Sleep    1s
    Run Keyword If    '${coluna}' == 'STATUS'                  validar pesquisa status               ${opcao_status}
validar pesquisa contrato
    Wait Until Element Contains    (//span[@class='tabular text-xs font-semibold'])[1]    ${CONTRATO}
    Log     ${CONTRATO}

validar pesquisa nome participante
    Wait Until Element Contains    (//td[@class='ng-star-inserted'])[2]                   ${NOME}
    Log    ${NOME}

validar pesquisa cpf_cnpj
    Wait Until Element Contains     (//td[@class='ng-star-inserted'])[1]                  ${CPF_CNPJ}
    Log    ${CPF_CNPJ}

validar pesquisa filial
    [Arguments]    ${opcao} 
    Run Keyword If    '${opcao}' == 'Poupex'
    ...    Page Should Contain Image        ${logo.poupex}
    # ...    Page Should Not Contain Image    (//img[@alt='Logo FHE'])[1]
    Run Keyword If    '${opcao}' == 'FHE'
    ...    Page Should Contain Image        ${logo.fhe}
    ...    Page Should Not Contain Image    ${logo.poupex}  
    Run Keyword If    '${opcao}' == 'FHE/POUPEX'
    ...    Page Should Contain Image        ${logo.fhe}
    ...    Page Should Contain Image        ${logo.poupex}

validar pesquisa situacao especial
    [Arguments]    ${opcao} 
    Run Keyword If    '${opcao}' == 'Pré-Execução'
    # ...    Wait Until Element Contains    (//span[@class='text-xs'][contains(.,'Pré-Execução')])[1]
    ...    Wait Until Element Contains    (//span[@class='text-xs'])[2]   Pré-Execução

    Run Keyword If    '${opcao}' == 'Execução Alienação Fiduciária - FHE'
    ...    Wait Until Element Contains    (//span[@class='text-xs'])[2]    Execução Alienação Fiduciária - FHE

    Run Keyword If    '${opcao}' == 'Execução Alienação Fiduciária - POUPEX'
    ...    Wait Until Element Contains    (//span[@class='text-xs'])[2]    Execução Alienação Fiduciária - POUPEX

validar pesquisa status
    [Arguments]    ${opcao_status} 
    Run Keyword If    '${opcao_status}' == 'Em análise'          Wait Until Element Contains    ${STATUS}    Em análise
    Run Keyword If    '${opcao_status}' == 'Em andamento'        Wait Until Element Contains    ${STATUS}    Em andamento
    # Run Keyword If    '${opcao_status}' == 'Em aprovação'        Wait Until Element Contains    ${STATUS}    Em aprovação
    # Run Keyword If    '${opcao_status}' == 'Aprovado'            Wait Until Element Contains    ${STATUS}    Aprovado
    # Run Keyword If    '${opcao_status}' == 'Indeferido'          Wait Until Element Contains    ${STATUS}    Indeferido
    