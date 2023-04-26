*** Settings ***
Library     SeleniumLibrary
Resource    ../../testdata/service/extrajudicialService.robot

*** Test Cases ***
CT01 - Login do Sistema de Execução Extrajudicial
    [Tags]        login_gerente
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando inserir o CPF do perdil Gerente de Divisão Extrajudicial
    Então acesso o Sistema de Execução Extrajudicial

CT02 - Visualizar Meus Dados no Sistema de Execução Extrajudicial
    [Tags]        meusdados_gerente
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando inserir o CPF do perdil Gerente de Divisão Extrajudicial
    E visualizar o Sistema de Execução Extrajudicial
    E acionar o botão de seleção junto ao nome do usuário logado
    E selecionar "Meus Dados"  
    Então o sistema exibe o nome do perfil "Gerente de Divisão Extrajudicial"



