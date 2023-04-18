*** Settings ***
Resource    ../../resources/commons/global.robot

*** Keywords ***
Abrir URL
    Open Browser    https://extrajudicialhomologa.hml.cloud.poupex/    chrome 
    Maximize Browser Window  

Inserir o cpf
    Wait Until Element Is Visible    id:cpf 
    Input Text       id:cpf          71225919134
    Click Element    css:button[value="Entrar"]

Validar o acesso
    Sleep    5
    Location Should Be    https://extrajudicialhomologa.hml.cloud.poupex/execucao-extra-judicial
    
     





    

