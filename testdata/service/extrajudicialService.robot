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

######################### CPF GERENTE E TERCERIZADA ##################################

Quando inserir o CPF do perfil Gerente de Divisão Extrajudicial
    Inserir o cpf do perfil gerente

Quando inserir o CPF do perfil Execução Alienação Fiduciária
    Inserir o cpf do perfil da terceirizada

######################### CT02 ######################################################

 E visualizar o Sistema de Execução Extrajudicial
    Validar o acesso

E acionar o botão de seleção junto ao nome do usuário logado
    Acionar o botão de seleção
    
E selecionar Meus Dados 
    Acionar o item Meus Dados
    
Então o sistema exibe o nome do perfil Execução Análise
    Visualizar o nome do perfil Execução Análise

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

######################### CT011 #################################################### 
 E incluir no campo de pesquisa Filial a opção FHE
    Incluir filial FHE

Então o sistema exibe no resultado da pesquisa somente os contratos Filial FHE
    Visualizar pesquisar por filial FHE

######################### CT012 #################################################### 
E incluir no campo de pesquisa Filial a opção FHE/POUPEX
    Incluir filial FHE/POUPEX

Então o sistema exibe no resultado da pesquisa somente os contratos Filial FHE/POUPEX
    Visualizar pesquisar por filial FHE/POUPEX

######################### CT013 #################################################### 
E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
    Incluir Situação Especial Execução Extrajudicial

Então o sistema exibe no resultado da pesquisa somente os contratos com Situação Especial Execução Extrajudicial
    Visualizar pesquisar por Situação Especial Execução Extrajudicial

######################### CT014 #################################################### 
E incluir no campo de pesquisa Situação Especial a opção Execução Alienação Fiduciária
    Incluir Situação Especial Execução Alienação Fiduciária

Então o sistema exibe no resultado da pesquisa somente os contratos com Situação Especial Execução Alienação Fiduciária
    Visualizar pesquisar por Situação Especial Execução Alienação Fiduciária

######################### CT015 #################################################### 

######################### CT016 #################################################### 
E incluir no campo de pesquisa Status do Contrato a opção Em análise
    Incluir Status do contrato Em análise

Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em análise
    Visualizar pesquisar por Status do Contrato na opção Em análise

######################### CT017 #################################################### 
E incluir no campo de pesquisa Status do Contrato a opção Em andamento
    Incluir Status do contrato Em andamento

Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em andamento
    Visualizar pesquisar por Status do Contrato na opção Em andamento

######################### CT018 #################################################### 
E incluir no campo de pesquisa Status do Contrato a opção Em aprovação
    Incluir Status do contrato Em aprovação
Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em aprovação
    Visualizar pesquisar por Status do Contrato na opção Em aprovação

######################### CT019 ####################################################
E incluir no campo de pesquisa Status do Contrato a opção Aprovado
    Incluir Status do contrato Aprovado
Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Aprovado
    Visualizar pesquisar por Status do Contrato na opção Aprovado

######################### CT020 ####################################################
E incluir no campo de pesquisa Status do Contrato a opção Indeferido
    Incluir Status do contrato Indeferido
Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Indeferido
    Visualizar pesquisar por Status do Contrato na opção Indeferido

######################### CT021 ####################################################
E visualizar no detalhamento do contrato o campo DADOS DO CLIENTE
    Validar o campo DADOS DO CLIENTE
Então o sistema exibe os campos NOME, CPF/CNPJ, GÊNERO,E-MAIL, DT. NASCIMENTO,TELEFONE,TEL. CELULAR,TEL. COMERCIAL e % PARTI
    Validar todos os campos do DADOS DO CLIENTE

######################### CT022 ####################################################
E visualizar no detalhamento do contrato o campo DADOS CONTRATUAIS
    Validar o campo DADOS CONTRATUAIS
Então o sistema exibe os campos VALOR FINANCIADO, PLANO, SD. MOEDA, PRAZO, DATA CONTRATO,TAXA JUROS, REAJUSTE, REMANESCENTE
    Validar todos os campos do DADOS CONTRATUAIS

######################### CT023 ####################################################
E visualizar no detalhamento do contrato o campo DADOS FINANCEIROS A RENEGOCIAR
    Validar o campo DADOS FINANCEIROS A RENEGOCIAR
Então o sistema exibe os campos DATA DE REFERÊNCIA, SALDO DEVEDOR TEÓRICO,CORREÇÃO PRO RATA,JUROS PRO RATA,FGTS,SUB-TOTAL,TOTAL ATRASO,TOTAL DA DÍVIDA,QTDE. ATRASO, DIAS ATRASO
    Validar todos os campos do DADOS FINANCEIROS A RENEGOCIAR

######################### CT024 ####################################################
E visualizar no detalhamento do contrato o campo ENDEREÇO DE AVISO
    Validar o campo ENDEREÇO DE AVISO
Então o sistema exibe todos os campos do ENDEREÇO DE AVISO
    Validar todos os campos do ENDEREÇO DE AVISO 

######################### CT025 ####################################################
E visualizar no detalhamento do contrato o campo ENDEREÇO DO IMÓVEL
    Validar o campo ENDEREÇO DO IMÓVEL
Então o sistema exibe os campos LOGRADOURO, CIDADE,BAIRRO,CEP,UF
    Validar todos os campos do ENDEREÇO DO IMÓVEL

######################### CT026 ####################################################
E visualizar no detalhamento do contrato o campo VARIÁVEIS DE RISCO
    Validar o campo VARIÁVEIS DE RISCO
Então o sistema exibe os campos NÍVEL DE RISCO,VALOR DA RA,VALOR DA PROVISÃO,VALOR DA PDD,DESEQUILIBRADO
    Validar todos os campos do VARIÁVEIS DE RISCO

######################### CT027 ####################################################
E visualizar no detalhamento do contrato o campo DADOS DO CARTÓRIO
    Validar o campo DADOS DO CARTÓRIO
Então o sistema exibe os campos CÓD. CARTÓRIO (CNS),NOME CARTÓRIO,UF CARTÓRIO e MATRÍCULA
    Validar todos os campos do DADOS DO CARTÓRIO

######################### CT028 ####################################################
E visualizar no detalhamento do contrato o campo ANEXOS 
    Validar o campo ANEXOS 
Então o sistema exibe os campos CONTRATO REGISTRADO, FICHA DE MATRÍCULA, FICHA MATRÍCULA GARAGEM,PLANILHA DE DÉBITO e LAUDO DE AVALIAÇÃO
    Validar todos os campos do ANEXOS

######################### CT029 ####################################################
Então o sistema exibe, no detalhamento, o campo SITUAÇÕES ESPECIAIS
    Validar o campo SITUAÇÕES ESPECIAIS   

######################### CT030 ####################################################
E visualizar no detalhamento do contrato o campo PARTICIPANTES
    Validar o campo PARTICIPANTES
Então o sistema exibe os campos CPF/CNPJ,Nome,Dt. Nascimento,Tipo e % Parti
    Validar todos os campos do PARTICIPANTES
######################### CT031 ###################################################
E visualizar no detalhamento do contrato o campo HISTÓRICO
    Validar o campo HISTÓRICO
Então o sistema exibe os campos Data , Ação e Autor
    Validar todos os campos do HISTÓRICO
######################### CT032 ###################################################
E no campo do anexo Contrato Registrado acionar o botao Importar
    Clicar no botão importar do anexo Contrato Registrado

E selecionar Contrato Registrado para editar
    Clicar no botão Selecionar em Contrato Registrado

E realizar a importação do arquivo pdf do campo Contrato Registrado
    Anexar arquivo contrato registrado
Então o sistema exibe a mensagem Arquivo anexado com sucesso!
    Visualizar Arquivo anexado com sucesso!

######################### CT033 ###################################################
#  E realizar a importação de todos os anexos obrigatórios
#      Anexar todos os anexos obrigatórios

# Então o sistema exibe a mensagem Arquivo anexado com sucesso!
#    Visualizar Arquivo anexado com sucesso!

# ############################# PARAMETRIZAÇÃO DE CUSTAS ########################
# E acionar o menu Custas
#     Clicar em Custas
# E visualizar a página de parametrização de Custas
#     Validar tela de parametrização de Custas
# Então o sistema exibe as 8 custas previamente cadastradas na parametrização
#     Validar as 8 custas cadastradas automaticamente

# ######## CT03X - Visualizar o cadastro de nova CUSTAS#####################
# E acionar o botão Nova custa
#     Clicar no botão Nova custa

    



