*** Settings ***
Library    SeleniumLibrary
Library    RequestsLibrary
Variables  properties.py
Variables   ../../testresource/pageobjects/extrajudicial_po.py
Library    ../../testresource/pageobjects/extrajudicial_po.py

*** Variables ***
###PERFIS###
&{PERFIL}                   EXECUCAO_ANALISE=71225919134
...                         GERENTE_DIVISAO=01075947146
...                         TERCEIRIZADA=03485932108
...                         SEMACESSO=00000000000
${STATUS}                   //table//tr[1]/td[7]/span[2]
# ${ANALISTA}                NOME=ALYSSON Vicuna de Oliveira
# ...                        CPF="712.259.191-34"
# ...                        EMAIL="alysson.oliveira@poupex.com.br"
# ...                        PERFIL="Execução Análise"
# ...                        UTA="GESIT"
# ${GERENTE}                 NOME=LEANDRO do Nascimento Teles
# ...                        CPF=010.759.471-46
# ...                        EMAIL=leandro.teles@poupex.com.br
# ...                        PERFIL=Gerente de Divisão Extrajudicial
# ...                        UTA=GESIT
# ${TERCEIRIZADA}            NOME=ESTEFANO Senhor Ferreira
# ...                        CPF=034.859.321-08
# ...                        EMAIL=estefano.ferreira@poupex.com.br
# ...                        PERFIL=Execução Alienação Fiduciária
# ...                        UTA=GESIT



*** Keywords ***
Abrir navegador   
    ${chrome_options} =     Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    #Call Method    ${chrome_options}    add_argument    --headless
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --disable-gpu
    Call Method    ${chrome_options}    add_argument    --ignore-ssl-errors
    Call Method    ${chrome_options}    add_argument    --ignore-certificate-errors
    Call Method    ${chrome_options}    add_argument    --disable-web-security
    Call Method    ${chrome_options}    add_argument    --disable-dev-shm-usage
    Call Method    ${chrome_options}    add_argument    --disable-setuid-sandbox
    Call Method    ${chrome_options}    add_argument    --disable-site-isolation-trials
    Call Method    ${chrome_options}    add_argument    --ignore-certificate-errors-spki-list
    Call Method    ${chrome_options}    add_argument    --disable-logging
    ${options}=     Call Method     ${chrome_options}    to_capabilities
    ${EXCLUDES}    Create list     enable-logging
    Call Method    ${chrome_options}    add_experimental_option    excludeSwitches  ${EXCLUDES}
    Open browser                ${url.extrajudicial}       chrome          options=${chrome_options}
    # Set Window Size    1920    1080
    Maximize browser Window
    #Open Browser                ${url.sistav}       chrome          options=add_experimental_option("detach", True)
    #Maximize Browser Window
    Wait Until Element Is Visible     ${loginPO.campoCpf}

Fechar navegador
    Capture Page Screenshot
    Close Browser

Logar no sistema
    [Arguments]    ${PERFIL}
    Run Keyword if   "${PERFIL}" == "EXECUCAO_ANALISE"   Logar no sistema    ${PERFIL.EXECUCAO_ANALISE}
...    ELSE   Run Keyword if   "${PERFIL}" == "GERENTE_DIVISAO"     Logar no sistema    ${PERFIL.GERENTE_DIVISAO}
...    ELSE   Run Keyword if   "${PERFIL}" == "TERCEIRIZADA"    Logar no sistema    ${PERFIL.TERCEIRIZADA}"

    Sleep                               2
    Wait Until Element Is Enabled       ${loginPO.campoCpf}
    Input Text                          ${loginPO.campoCpf}     ${PERFIL}
    Click Element                       ${loginPO.btnEntrar}
    # Set Global Variable                 ${TEST_TAGS}

Validar o acesso
    Sleep    2
    Title Should Be    Execução Extrajudicial

Acessar menu do usuário
    Wait Until Element Is Visible    ${menuUsuario.menuDrop}
    Click Element                    ${menuUsuario.menuDrop}
    # Sleep    5s

# Acesso ao "${subMenu}"
#     [Arguments]    ${subMenu}
#     Run Keyword If    '${subMenu}' == 'Meus dados'    Click Element    ${menuUsuario.subMenuMeusDados}
#     Run Keyword If    '${subMenu}' == 'Sair'          Click Element    ${menuUsuario.subMenuSair}
#     Run Keyword If    '${subMenu}' == 'Migrar'        Click Element    ${menuUsuario.subMenuMigrar}
#     Run Keyword If    '${subMenu}' == 'Atualizar'     Click Element    ${menuUsuario.subMenuAtualizar}
#     Run Keyword If    '${subMenu}' == 'Notificações'  Click Element    ${menuUsuario.subMenuNotificacoes}

Acessar submenu
    [Arguments]    ${subMenu}
    ${subMenuSelecionado} =    Retorna Sub Menu    ${subMenu}
    Click Element    ${subMenuSelecionado}

