*** Settings ***
Resource    ../dao/extrajudicialDAO.robot

*** Keywords ***
Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Abrir URL

Quando eu inserir o CPF
    Inserir o cpf
Então acesso o Sistema de Execução Extrajudicial
    Validar o acesso

