*** Settings ***
Resource          ../resources/commons/global.robot
Resource          ../testdata/Service/extrajudicial_service.robot
Test Setup        Abrir navegador
Test Teardown     Fechar navegador

*** Test Cases ***

CT01 - Visualização do perfil “Execução Análise” atribuído a um usuário que é analista.
    [Tags]    perfil
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN aciono o menu do usuário
    AND acesso o menu "Meus dados"
    THEN o sistema exibe os dados do usuário com o perfil "Execução Análise"

CT02 - Visualização do perfil “Gerente Divisão Extrajudicial” atribuído a um usuário que é analista.
    [Tags]    perfil
    GIVEN que faça login no sistema    ${PERFIL.GERENTE_DIVISAO}
    WHEN aciono o menu do usuário
    AND acesso o menu "Meus dados"
    THEN o sistema exibe os dados do usuário com o perfil "Gerente Divisão Extrajudicial"

CT03 - Visualização do perfil “Execução Alienação Fiduciária” atribuído a um usuário que é analista.
    [Tags]    perfil
    GIVEN que faça login no sistema    ${PERFIL.TERCEIRIZADA}
    WHEN aciono o menu do usuário
    AND acesso o menu "Meus dados"
    THEN o sistema exibe os dados do usuário com o perfil "Execução Alienação Fiduciária"
