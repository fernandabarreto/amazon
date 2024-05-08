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
   E selecionar Meus Dados
   Então o sistema exibe o nome do perfil Execução Análise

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

CT05 – Visualizar as colunas do resultado da pesquisa dos contratos do Sistema Execução Extrajudicial.
	[Tags]        colunas_resultado_pesquisa
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   Então o sistema exibe as colunas do resultado da pesquisa CONTRATO, CPF/CNPJ, CLIENTE, TIPO, FILIAL, SITUAÇÃO ESPECIAL , STATUS

CT06 – Visualizar pesquisa de contratos por número do CONTRATO do Sistema Execução Extrajudicial.
	[Tags]        pesquisa_numero_contrato
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente o contrato com número de contrato pesquisado

CT07 - Visualizar o detalhamento do contrato no Sistema de Execução Extrajudicial
  	 [Tags]       detalhamento_contrato
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   Então o sistema exibe o detalhamento do contrato

CT08 – Visualizar pesquisa de contratos por NOME DO PARTICIPANTE do Sistema Execução Extrajudicial.
	[Tags]        pesquisa_nome_cliente
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa NOME DO PARTICIPANTE o nome um cliente
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente o contrato com o NOME DO PARTICIPANTE pesquisado

CT09 – Visualizar pesquisa de contratos por CPF/CNPJ do Sistema Execução Extrajudicial.
	[Tags]        pesquisa_CPF
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CPF/CNPJ o CPF de um cliente
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente o contrato com o CPF/CNPJ pesquisado

CT010 – Visualizar pesquisa de contratos por filial POUPEX
	[Tags]        pesquisa_filial_POUPEX
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Filial a opção POUPEX
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos Filial POUPEX

CT011 – Visualizar pesquisa de contratos por filial FHE
	[Tags]        pesquisa_filial_FHE
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Filial a opção FHE
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos Filial FHE

# CT012 – Visualizar pesquisa de contratos por filial FHE/POUPEX
#  	[Tags]        pesquisa_filial_FHE_POUPEX
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo Execução Extrajudicial
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Filial a opção FHE/POUPEX
#     E acionar o botão Pesquisar
#     Então o sistema exibe no resultado da pesquisa somente os contratos Filial FHE/POUPEX

CT013 – Visualizar pesquisa de contratos por Situação Especial Execução Extrajudicial
	[Tags]        pesquisa_situaçaoespecial_Execução Extrajudicial
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos com Situação Especial Execução Extrajudicial

CT014 – Visualizar pesquisa de contratos por Situação Especial Execução Alienação Fiduciária
	[Tags]       pesquisa_situaçaoespecial_Execução Alienação Fiduciária
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Situação Especial a opção Execução Alienação Fiduciária
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos com Situação Especial Execução Alienação Fiduciária

# CT015 – Visualizar pesquisa de contratos por Situação Especial Outros
#  	[Tags]       pesquisa_situaçaoespecial_outros
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo Execução Extrajudicial
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Outros
#     E acionar o botão Pesquisar
#     Então o sistema exibe no resultado da pesquisa somente os contratos Pendente ou Regularizado

CT016 – Visualizar pesquisa de contratos por Status do Contrato Em análise
	[Tags]       pesquisa_status_em_analise
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
   E incluir no campo de pesquisa Status do Contrato a opção Em análise
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em análise

CT017 – Visualizar pesquisa de contratos por Status do Contrato Em andamento
	[Tags]       pesquisa_status_em_andamento
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
   E incluir no campo de pesquisa Status do Contrato a opção Em andamento
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em andamento

CT018 – Visualizar pesquisa de contratos por Status do Contrato Em aprovação
	[Tags]       pesquisa_status_em_aprovacao
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
   E incluir no campo de pesquisa Status do Contrato a opção Em aprovação
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Em aprovação

CT019 – Visualizar pesquisa de contratos por Status do Contrato Aprovado
	[Tags]       pesquisa_status_aprovado
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
   E incluir no campo de pesquisa Status do Contrato a opção Aprovado
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Aprovado

CT020 – Visualizar pesquisa de contratos por Status do Contrato Indeferido
	[Tags]       pesquisa_status_indeferido
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
   E incluir no campo de pesquisa Status do Contrato a opção Indeferido
   E acionar o botão Pesquisar
   Então o sistema exibe no resultado da pesquisa somente os contratos com Status do Contrato na opção Indeferido

CT021 – Visualizar, no detalhamento do contrato, o campo DADOS DO CLIENTE
	[Tags]       detalhamento_dados_cliente
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo DADOS DO CLIENTE
   Então o sistema exibe os campos NOME, CPF/CNPJ, GÊNERO,E-MAIL, DT. NASCIMENTO,TELEFONE,TEL. CELULAR,TEL. COMERCIAL e % PARTI

CT022 – Visualizar, no detalhamento do contrato, o campo DADOS CONTRATUAIS
	[Tags]       detalhamento_dados_contratuais
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo DADOS CONTRATUAIS
   Então o sistema exibe os campos VALOR FINANCIADO, PLANO, SD. MOEDA, PRAZO, DATA CONTRATO,TAXA JUROS, REAJUSTE, REMANESCENTE

CT023– Visualizar, no detalhamento do contrato, o campo DADOS FINANCEIROS A RENEGOCIAR
	[Tags]       detalhamento_ dados_financeiros_a_renegociar
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo DADOS FINANCEIROS A RENEGOCIAR
   Então o sistema exibe os campos DATA DE REFERÊNCIA, SALDO DEVEDOR TEÓRICO,CORREÇÃO PRO RATA,JUROS PRO RATA,FGTS,SUB-TOTAL,TOTAL ATRASO,TOTAL DA DÍVIDA,QTDE. ATRASO, DIAS ATRASO

CT024 – Visualizar, no detalhamento do contrato, o campo ENDEREÇO DE AVISO
	[Tags]       detalhamento_ endereço_aviso
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo ENDEREÇO DE AVISO
   Então o sistema exibe todos os campos do ENDEREÇO DE AVISO

CT025 – Visualizar, no detalhamento do contrato, o campo ENDEREÇO DO IMÓVEL
	[Tags]       detalhamento_ endereço_imovel
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo ENDEREÇO DO IMÓVEL
   Então o sistema exibe os campos LOGRADOURO, CIDADE,BAIRRO,CEP,UF

CT026 – Visualizar, no detalhamento do contrato, o campo VARIÁVEIS DE RISCO
	[Tags]       detalhamento_ variaveis_risco
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo VARIÁVEIS DE RISCO
   Então o sistema exibe os campos NÍVEL DE RISCO,VALOR DA RA,VALOR DA PROVISÃO,VALOR DA PDD,DESEQUILIBRADO

CT027 – Visualizar, no detalhamento do contrato, o campo DADOS DO CARTÓRIO
	[Tags]       detalhamento_dados_cartorio
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo DADOS DO CARTÓRIO
   Então o sistema exibe os campos CÓD. CARTÓRIO (CNS),NOME CARTÓRIO,UF CARTÓRIO e MATRÍCULA

CT028 – Visualizar, no detalhamento do contrato, o campo ANEXOS
	[Tags]       detalhamento_ anexos
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo ANEXOS
   Então o sistema exibe os campos CONTRATO REGISTRADO, FICHA DE MATRÍCULA, FICHA MATRÍCULA GARAGEM,PLANILHA DE DÉBITO e LAUDO DE AVALIAÇÃO

CT029 – Visualizar, no detalhamento do contrato, o campo SITUAÇÕES ESPECIAIS
   [Tags]       detalhamento_ situaçoes_especiais
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   Então o sistema exibe, no detalhamento, o campo SITUAÇÕES ESPECIAIS

# CT030– Visualizar, no detalhamento do contrato, o campo PARTICIPANTES
# 	[Tags]       detalhamento_ participantes
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo Execução Extrajudicial
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa CONTRATO o número de um contrato
#     E acionar o botão Pesquisar
#     E selecionar o contrato pesquisado
#     E visualizar no detalhamento do contrato o campo PARTICIPANTES
#     Então o sistema exibe os campos CPF/CNPJ,Nome,Dt. Nascimento,Tipo e % Parti

CT031 – Visualizar, no detalhamento do contrato, o campo HISTÓRICO
   [Tags]       detalhamento_historico
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa CONTRATO o número de um contrato
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E visualizar no detalhamento do contrato o campo HISTÓRICO
   Então o sistema exibe os campos Data , Ação e Autor

CT032 – Visualizar a importação do arquivos do campo de ANEXOS
 	[Tags]       importacao_contrato registrado
   Dado que eu acesse a URL do Sistema de Execução Extrajudicial
   Quando acessar o módulo Execução Extrajudicial
   E acionar o menu Contratos
   E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
   E incluir no campo de pesquisa Status do Contrato a opção Em análise
   E acionar o botão Pesquisar
   E selecionar o contrato pesquisado
   E no campo do anexo Contrato Registrado acionar o botao Importar
   E realizar a importação do arquivo pdf do campo Contrato Registrado
   Então o sistema exibe a mensagem Arquivo anexado com sucesso!

# CT033 – Visualizar a importação do arquivos do campo de ANEXOS
#     [Tags]       importacao_anexos_obrigatorios
#     Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#     Quando acessar o módulo Execução Extrajudicial
#     E acionar o menu Contratos
#     E incluir no campo de pesquisa Situação Especial a opção Execução Extrajudicial
#     E incluir no campo de pesquisa Status do Contrato a opção Em análise
#     E acionar o botão Pesquisar
#     E selecionar o contrato pesquisado
#     E realizar a importação de todos os anexos obrigatórios
#     Então o sistema exibe a mensagem Arquivo anexado com sucesso!

# CT03X - Visualizar a parametrização de CUSTAS  
#    [Tags]        visualizar_parametrização_custas
#    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#    Quando acessar o módulo Execução Extrajudicial
#    E acionar o menu Custas
#    E visualizar a página de parametrização de Custas
#    Então o sistema exibe as 8 custas previamente cadastradas na parametrização

# CT03X - Visualizar o cadastro de nova CUSTAS  
#    [Tags]        visualizar_parametrização_custas
#    Dado que eu acesse a URL do Sistema de Execução Extrajudicial
#    Quando acessar o módulo Execução Extrajudicial
#    E acionar o menu Custas
#    E visualizar a página de parametrização de Custas
#    E acionar o botão Nova custa
#    E no campo descrição de pagamento incluir o nome da Nova custa
#    E acionar o botão Salvar
#    Então o sistema exibe a mensagem Custa criada com sucesso!


   



