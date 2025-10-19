*** Settings ***
Variables   ../../testresource/pageobjects/amazon_po.py
Library    ../../testresource/pageobjects/amazon_po.py
Variables  properties.py
Library    SeleniumLibrary




*** Keywords ***
Abrir navegador   
    Open Browser    ${url.amazon}     ${url.BROWSER}
    

