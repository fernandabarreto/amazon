*** Settings ***
Library     SeleniumLibrary
Resource    ../../testdata/service/extrajudicialService.robot
Test Setup    Abrir navegador
Test Teardown     Fechar navegador

*** Test Cases ***
CT01 - Login do Sistema de Execução Extrajudicial
    [Tags]        login_analista
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando inserir o CPF do perfil Execução Análise
    Então acesso o Sistema de Execução Extrajudicial 

CT02 - Visualizar Meus Dados no Sistema de Execução Extrajudicial
    [Tags]        meusdados_analista
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando inserir o CPF do perfil Execução Análise
    E visualizar o Sistema de Execução Extrajudicial
    E acionar o botão de seleção junto ao nome do usuário logado
    E selecionar "Meus Dados"  
    Então o sistema exibe o nome do perfil "Execução Análise"

