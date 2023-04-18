*** Settings ***
Library     SeleniumLibrary
Resource    ../testdata/service/extrajudicialService.robot

*** Test Cases ***
CT01 - Login do Sistema de Execução Extrajudicial
    [Tags]        login
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando eu inserir o CPF
    Então acesso o Sistema de Execução Extrajudicial  


   
