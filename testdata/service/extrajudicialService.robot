*** Settings ***
Resource    ../dao/extrajudicialDAO.robot


*** Keywords ***
######################### CT01 ######################################################
Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Validar URL

Quando inserir o CPF do perfil Execução Análise
    Inserir o cpf do perfil analista
Então acesso o Sistema de Execução Extrajudicial
    Validar o acesso

######################### CT02 ######################################################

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

######################### CT03  ######################################################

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

######################### CT04 ####################################################

Então o sistema exibe os campos de pesquisa CONTRATO, NOME DO PARTICIPANTE, CPF/CNPJ, FILIAL, SITUAÇÃO ESPECIAL, STATUS DO CONTRATO
    Validar os filtros de pesquisa

######################### CT05 ####################################################

Então o sistema exibe as colunas do resultado da pesquisa CONTRATO, CPF/CNPJ, CLIENTE, TIPO, FILIAL, SITUAÇÃO ESPECIAL , STATUS
    Validar as colunas do resultado da pesquisa

######################### CT06 ####################################################
E incluir no campo de pesquisa CONTRATO o número de um contrato
    Incluir número de contrato

E acionar o botão Pesquisar
    Clicar no botão pesquisar

Então o sistema exibe no resultado da pesquisa somente o contrato com número de contrato pesquisado
    Visualizar pesquisa por número de contrato

E selecionar o contrato pesquisado
    Clicar no botão de seleção de contrato

######################### CT07 ####################################################

Então o sistema exibe o detalhamento do contrato
    Visualizar o detalhamento do contrato

######################### CT08 #################################################### 
E incluir no campo de pesquisa NOME DO PARTICIPANTE o nome um cliente 
    Incluir nome do cliente
Então o sistema exibe no resultado da pesquisa somente o contrato com o NOME DO PARTICIPANTE pesquisado
    Visualizar pesquisar por nome de cliente

######################### CT09 #################################################### 
E incluir no campo de pesquisa CPF/CNPJ o CPF de um cliente 
    Incluir CPF do cliente
Então o sistema exibe no resultado da pesquisa somente o contrato com o CPF/CNPJ pesquisado
    Visualizar pesquisar por CPF do cliente

######################### CT010 #################################################### 
E incluir no campo de pesquisa Filial a opção POUPEX 
    Incluir filial POUPEX

Então o sistema exibe no resultado da pesquisa somente os contratos Filial POUPEX
    Visualizar pesquisar por filial POUPEX





