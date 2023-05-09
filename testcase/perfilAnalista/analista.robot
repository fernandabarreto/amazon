*** Settings ***
Library           SeleniumLibrary
Resource          ../../testdata/service/extrajudicialService.robot
Test Setup        Abrir navegador
Test Teardown     Fechar navegador

*** Test Cases ***
CT01 - Login do Sistema de Execução Extrajudicial
    [Tags]        login
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando inserir o CPF do perfil Execução Análise
    Então acesso o Sistema de Execução Extrajudicial 

CT02 - Visualizar Meus Dados no Sistema de Execução Extrajudicial
    [Tags]        meusdados
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando inserir o CPF do perfil Execução Análise
    E visualizar o Sistema de Execução Extrajudicial
    E acionar o botão de seleção junto ao nome do usuário logado
    E selecionar "Meus Dados"  
    Então o sistema exibe o nome do perfil "Execução Análise"

CT03 - Visualizar lista de contratos no Sistema de Execução Extrajudicial
 	[Tags]        listarcontratos
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando acessar o módulo Execução Extrajudicial
    E acionar o menu Contratos
    Então o sistema exibe em tela a lista de contratos do Sistema de Execução Extrajudicial

CT04 – Visualizar os campos do filtro de pesquisa dos contratos do Sistema Execução Extrajudicial.  
 	[Tags]        filtro_pesquisa
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando acessar o módulo Execução Extrajudicial
    E acionar o menu Contratos
    Então o sistema exibe os campos de pesquisa CONTRATO, NOME DO PARTICIPANTE, CPF/CNPJ, FILIAL, SITUAÇÃO ESPECIAL, STATUS DO CONTRATO

# CT05 – Visualizar as colunas do resultado da pesquisa dos contratos do Sistema Execução Extrajudicial.  
#  	[Tags]        colunas_resultadodapesquisa_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo Execução Extrajudicial
#     E acionar o menu Contratos
#     Então o sistema exibe as colunas 
#     CONTRATO
#     CPF/CNPJ
#     CLIENTE
#     TIPO
#     FILIAL
#     SITUAÇÃO ESPECIAL 
#     STATUS


CT06 – Visualizar pesquisa de contratos por número do CONTRATO do Sistema Execução Extrajudicial.   
 	[Tags]        pesquisa_numero_contrato
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando acessar o módulo Execução Extrajudicial
    E acionar o menu Contratos
    E incluir no campo de pesquisa CONTRATO o número de um contrato
    E acionar o botão Pesquisar
    Então o sistema exibe no resultado da pesquisa somente o contrato com número de contrato pesquisado

CT07 - XXXX no Sistema de Execução Extrajudicial
   	 [Tags]       detalhamento_contrato
    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
    Quando acessar o módulo Execução Extrajudicial
    E acionar o menu Contratos
    E incluir no campo de pesquisa CONTRATO o número de um contrato
    E acionar o botão Pesquisar
    E selecionar o contrato pesquisado
    Então o sistema exibe o detalhamento do contrato
    

# CT07 – Visualizar pesquisa de contratos por NOME DO PARTICIPANTE do Sistema Execução Extrajudicial.  
#  	[Tags]        pesquisa_por_nome_contrato_
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo Execução Extrajudicial
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa NOME DO PARTICIPANTE o nome um cliente 
#     E acionar o botão Pesquisar
#     Então o sistema exibe no resultado da pesquisa somente o contrato com o NOME DO PARTICIPANTE pesquisado.

# CT08 – Visualizar pesquisa de contratos por CPF/CNPJ do Sistema Execução Extrajudicial.  
#  	[Tags]        pesquisa_por_CPF_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo Execução Extrajudicial
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa CPF/CNPJ o CPF de um cliente 
#     E acionar o botão Pesquisar
#     Então o sistema exibe no resultado da pesquisa somente o contrato com o CPF/CNPJ pesquisado.

# CT09 – Visualizar pesquisa de contratos por filial POUPEX
#  	[Tags]        pesquisa_por_filial_POUPEX_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Filial a opção “POUPEX” 
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos Filial “POUPEX”

# CT010 – Visualizar pesquisa de contratos por filial FHE
#  	[Tags]        pesquisa_por_filial_FHE_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Filial a opção FHE
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos Filial FHE


# CT011 – Visualizar pesquisa de contratos por filial FHE/POUPEX
#  	[Tags]        pesquisa_por_filial_FHE_POUPEX _analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Filial a opção FHE/POUPEX
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos Filial FHE/POUPEX

# CT012 – Visualizar pesquisa de contratos por Situação Especial Execução Extrajudicial
#  	[Tags]        pesquisa_situaçaoespecial_Execução Extrajudicial_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos com Situação Especial Execução Extrajudicial

# CT013 – Visualizar pesquisa de contratos por Situação Especial Execução Alienação Fiduciária
#  	[Tags]       pesquisa_situaçaoespecial_Execução Alienação Fiduciária_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Execução Alienação Fiduciária
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos com Situação Especial Execução Alienação Fiduciária

# CT014 – Visualizar pesquisa de contratos por Situação Especial Outros
#  	[Tags]       pesquisa_situaçaoespecial_outros_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Outros
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos Pendente ou Regularizado

# CT015 – Visualizar pesquisa de contratos por Status do Contrato Em análise
#  	[Tags]       pesquisa_status_em_analise_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
#     E incluir no campo de pesquisa Status do Contrato a opção Em análise
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em análise

# CT016 – Visualizar pesquisa de contratos por Status do Contrato Em andamento
#  	[Tags]       pesquisa_status_em_andamento_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
#     E incluir no campo de pesquisa Status do Contrato a opção Em andamento 
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em andamento

# CT017 – Visualizar pesquisa de contratos por Status do Contrato Em aprovação
#  	[Tags]       pesquisa_status_em_aprovacao_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo Execução Extrajudicial
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
#     E incluir no campo de pesquisa Status do Contrato a opção Em aprovação
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em aprovação

# CT018 – Visualizar pesquisa de contratos por Status do Contrato Aprovado
#  	[Tags]       pesquisa_status_aprovado_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
#     E incluir no campo de pesquisa Status do Contrato a opção Aprovado
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Aprovado

# CT019 – Visualizar pesquisa de contratos por Status do Contrato Indeferido
# 	[Tags]       pesquisa_status_indeferido_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
#     E incluir no campo de pesquisa Status do Contrato a opção Indeferido
#     E acionar o botão “Pesquisar”
#     Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Indeferido


# CT020 – Visualizar o detalhamento de um contrato
# 	[Tags]	detalhamento_do_contrato_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe o detalhamento do contrato selecionado

# CT021– Visualizar, no detalhamento do contrato, o campo Dados do Cliente
# 	[Tags]       detalhamento_dados_do_cliente _analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Dados do Cliente

# CT022– Visualizar, no detalhamento do contrato, o campo Dados Contratuais
# 	[Tags]       detalhamento_dados_contratuais_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Dados Contratuais

# CT023– Visualizar, no detalhamento do contrato, o campo Dados Financeiros a Renegociar
# 	[Tags]       detalhamento_ dados_financeiros_a_renegociar _analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Dados Financeiros a Renegociar

# CT023– Visualizar, no detalhamento do contrato, o campo Dados Financeiros a Renegociar
# 	[Tags]       detalhamento_ dados_financeiros_a_renegociar _analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Dados Financeiros a Renegociar

# CT024 – Visualizar, no detalhamento do contrato, o campo Endereço de Aviso
# 	[Tags]       detalhamento_ endereço_de_aviso _analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Endereço de Aviso

# CT025 – Visualizar, no detalhamento do contrato, o campo Endereço do Imóvel
# 	[Tags]       detalhamento_ endereço_do_imovel_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Endereço do Imóvel

# CT026 – Visualizar, no detalhamento do contrato, o campo Variáveis de Risco
# 	[Tags]       detalhamento_ variaveis_de_risco_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Variáveis de Risco




















# CT027 – Visualizar, no detalhamento do contrato, o campo Dados do Cartório
# 	[Tags]       detalhamento_ dados_do_cartorio_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Dados do Cartório

# CT028 – Visualizar, no detalhamento do contrato, o campo Anexos
# 	[Tags]       detalhamento_ anexos_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Anexos

# CT029 – Visualizar, no detalhamento do contrato, o campo Situações Especiais
# 	[Tags]       detalhamento_ situaçoes_especiais _analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Situações Especiais

# CT030 – Visualizar, no detalhamento do contrato, o campo Participantes
# 	[Tags]       detalhamento_ participantes_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Participantes


# CT031 – Visualizar, no detalhamento do contrato, o campo Histórico
# 	[Tags]       detalhamento_historico_analista
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo “Execução Extrajudicial”
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Contrato o número do contrato desejado (0100029852707)
#     E acionar o botão “Pesquisar”
#     E selecionar o contrato
#     Então o sistema exibe no detalhamento do contrato o campo Histórico

