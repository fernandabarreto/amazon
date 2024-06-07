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
    Run Keyword If    '${botao}' == "Pesquisar"    Click Button    Pesquisar
    Run Keyword If    '${botao}' == "Limpar"       Click Button    Limpar

filtrar pelo campo
    [Arguments]    ${filtro}
    Run Keyword If    '${filtro}' == 'CONTRATO'                 filtrar numero contrato
    Run Keyword If    '${filtro}' == 'NOME_DO_PARTICIPANTE'     filtrar nome participante
    Run Keyword If    '${filtro}' == 'CPF_CNPJ'                 filtrar cpf_cnpj

filtrar numero contrato
    Wait Until Element Is Visible    //*[@class="dt-card"]
    ${CONTRATO}    Get Text          (//span[@class='tabular text-xs font-semibold'])[1]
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
    [Arguments]    ${lista}
    Run Keyword If    '${lista}' == 'CONTRATO'                validar pesquisa contrato
    Run Keyword If    '${lista}' == 'NOME_DO_PARTICIPANTE'    validar pesquisa nome participante
    Run Keyword If    '${lista}' == 'CPF_CNPJ'                validar pesquisa cpf_cnpj

validar pesquisa contrato
    Wait Until Element Contains    (//span[@class='tabular text-xs font-semibold'])[1]    ${CONTRATO}
    Log     ${CONTRATO}

validar pesquisa nome participante
    Wait Until Element Contains    (//td[@class='ng-star-inserted'])[2]                   ${NOME}
    Log    ${NOME}

validar pesquisa cpf_cnpj
    Wait Until Element Contains     (//td[@class='ng-star-inserted'])[1]                  ${CPF_CNPJ}
    Log    ${CPF_CNPJ}