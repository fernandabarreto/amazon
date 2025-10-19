*** Settings ***
Resource    ../../resources/commons/global.robot
Variables   ../../testresource/pageobjects/amazon_po.py
Variables   ../../resources/commons/properties.py


Library    XML

*** Variables ***

*** Keywords ***
ados da homed
    Click Element        ${menuHome.buttonMega}
    Wait Until Element Is Visible       ${menuHome.buttonMega} 
Verificar se o titulo da pagína fica "${menuHome.ValidarTitulo}"
    Title Should Be      ${menuHome.ValidarTitulo}       

    #Sleep   05
Verificar se aprece a categoria 
   Wait Until Element Contains    ${menuHome.NomeCategoria}    
   # Sleep   10

home page da Amazon     
    Click Element     ${pesquisaproduto.buttonTexto}
pesquisar pelo produto "${pesquisaproduto.adicionarText}" 
    Input Text        ${pesquisaproduto.adicionarTexto}    ${pesquisaproduto.adicionarText}
    Click Element     ${pesquisaproduto.buttonPesuisa}

verificar o nome do produto "Console Xbox Series S"
    Wait Until Element Is Visible     ${pesquisaproduto.validaTexto}    
        Sleep    10

adicionar no carrinho de compras 
   Click Element     ${comprarProduto.buttonCarrinho}
   Click Button    ${comprarProduto.buttonAdcCarrinho}
   Wait Until Element Is Visible    ${comprarProduto.buttonProtecao}
   Click Element      ${comprarProduto.buttonProtecao}
   Sleep    05


remover Produto do Carrinho
    Click Element     ${limparproduto.buttonCarrinho}
    Click Element    ${limparproduto.buttonClear}
    Sleep    05