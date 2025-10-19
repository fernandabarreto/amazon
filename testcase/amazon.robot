*** Settings ***
Resource          ../resources/commons/global.robot
Resource          ../testdata/Service/amazon_service.robot
Test Setup        Abrir navegador
Test Teardown     Take Screenshot 
Library    Screenshot

*** Keywords ***


*** Test Cases ***      
CT001 - Acessar o menu "Mais Vendidos"
    GIVEN estou na home page da Amazon
    AND Verificar se o titulo da pagína fica "Amazon.com.br Mais Vendidos: Os itens mais populares na Amazon"
    AND Verificar se aprece a categoria

CT002 - pesquisa de um Produto
    #[Tags]    dup
    GIVEN que estou na home page da Amazon.com.br 
    AND pesquisar pelo produto "Xbox Series S" 
    #WHEN o título da página deve ficar "Amazon.com.br : Xbox Series S"
    THEN verificar o nome do produto "Console Xbox Series S"

CT003 - adicionar no carrinho de compras
    #[Tags]    dup
    GIVEN que estou na home page da Amazon.com.br 
    AND pesquisar pelo produto "Xbox Series S" 
    THEN adicionar no carrinho de compras 
CT004 - remover Produto do Carrinho
    [Tags]    dup
    GIVEN que estou na home page da Amazon.com.br 
    AND pesquisar pelo produto "Xbox Series S" 
    THEN adicionar no carrinho de compras 
    AND remover Produto do Carrinho