*** Settings ***
Resource    ../dao/extrajudicialDAO.robot


*** Keywords ***
Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Validar URL

Quando inserir o CPF do perfil Execução Análise
    Inserir o cpf do perfil analista
Então acesso o Sistema de Execução Extrajudicial
    Validar o acesso

Quando inserir o CPF do perfil Gerente de Divisão Extrajudicial
    Inserir o cpf do perfil gerente

Quando inserir o CPF do perfil Execução Alienação Fiduciária
    Inserir o cpf do perfil da terceirizada

 E visualizar o Sistema de Execução Extrajudicial
    Validar o acesso

E acionar o botão de seleção junto ao nome do usuário logado
    Acionar o botão de seleção
    
E selecionar "Meus Dados" 
    Acionar o item "Meus Dados"
    
Então o sistema exibe o nome do perfil "Execução Análise"
    Visualizar o nome do perfil "Execução Análise"

Quando inserir o CPF do perdil "Gerente de Divisão Extrajudicial"
    Visualizar o nome do perfil "Gerente de Divisão Extrajudicial"

Então o sistema exibe o nome do perfil "Gerente de Divisão Extrajudicial"
    Visualizar o nome do perfil "Gerente de Divisão Extrajudicial"

Então o sistema exibe o nome do perfil "Execução Alienação Fiduciária"
    Visualizar o nome do perfil "Execução Alienação Fiduciária"

Quando acessar o módulo Execução Extrajudicial
    Inserir o cpf do perfil analista
    Acessar o módulo Execução Extrajudicial

E acionar o menu Contratos
     Clicar no módulo Contratos

Então o sistema exibe em tela a lista de contratos do Sistema de Execução Extrajudicial
    Visualizar a lista de contratos



