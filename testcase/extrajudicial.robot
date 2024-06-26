*** Settings ***
Resource          ../resources/commons/global.robot
Resource          ../testdata/Service/extrajudicial_service.robot
Test Setup        Abrir navegador
Test Teardown     Fechar navegador


*** Keywords ***



*** Test Cases ***
################################### CT's CENÁRIO 01 ####################################
CN01_CT01 - Visualização do perfil “Execução Análise” atribuído a um usuário que é analista.
    [Tags]    perfil
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN aciono o menu do usuário
    AND acesso o menu "Meus dados"
    THEN o sistema exibe os dados do usuário com o perfil "Execução Análise"

CN01_CT02 - Visualização do perfil “Gerente Divisão Extrajudicial” atribuído a um usuário que é analista.
    [Tags]    perfil
    GIVEN que faça login no sistema    ${PERFIL.GERENTE_DIVISAO}
    WHEN aciono o menu do usuário
    AND acesso o menu "Meus dados"
    THEN o sistema exibe os dados do usuário com o perfil "Gerente Divisão Extrajudicial"

CN01_CT03 - Visualização do perfil “Execução Alienação Fiduciária” atribuído a um usuário que é analista.
    [Tags]    perfil
    GIVEN que faça login no sistema    ${PERFIL.TERCEIRIZADA}
    WHEN aciono o menu do usuário
    AND acesso o menu "Meus dados"
    THEN o sistema exibe os dados do usuário com o perfil "Execução Alienação Fiduciária"

#################################### CT's CENÁRIO 02 ####################################
CN02_CT01 – Filtrar por número do contrato
    [Tags]    status
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro "CONTRATO” "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa "CONTRATO"

CN02_CT02 – Filtrar por nome do participante
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro "NOME_DO_PARTICIPANTE” "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa "NOME_DO_PARTICIPANTE"

CN02_CT03 – Filtrar por CPF/CNPJ
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro "CPF_CNPJ” "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa "CPF_CNPJ"

CN02_CT04 - FIltrar por Filial - Poupex
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro combobox "FILIAL" "Poupex" "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa combobox "FILIAL" "POUPEX"

CN02_CT05 – Filtrar por Filial - FHE
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro combobox "FILIAL" "FHE" "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa combobox "FILIAL" "FHE"

CN02_CT06 – Filtrar por Filial - FHE/POUPEX
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro combobox "FILIAL" "FHE/POUPEX" "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa combobox "FILIAL" "FHE/POUPEX"

CN02_CT07 – Filtrar por Situação Especial - Pré Execução
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro combobox "SIT_ESPECIAL" "Pré-Execução" "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa combobox "SIT_ESPECIAL" "Pré-Execução"

CN02_CT08 – Filtrar por Situação Especial - Execução Alienação Fiduciária - FHE
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro combobox "SIT_ESPECIAL" "Execução Alienação Fiduciária - FHE" "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa combobox "SIT_ESPECIAL" "Execução Alienação Fiduciária - FHE"

CN02_CT09 – Filtrar por Situação Especial - Execução Alienação Fiduciária - POUPEX
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro combobox "SIT_ESPECIAL" "Execução Alienação Fiduciária - POUPEX" "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa combobox "SIT_ESPECIAL" "Execução Alienação Fiduciária - POUPEX"

CN02_CT10 – Filtrar por Status do Contrato - Em análise
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro combobox status "SIT_ESPECIAL" "Pré-Execução" "STATUS" "Em análise" "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa combobox "STATUS" "Em análise"

CN02_CT11 – Filtrar por Status do Contrato - Em andamento
    GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
    WHEN pesquiso um contrato com o filtro combobox status "SIT_ESPECIAL" "Pré-Execução" "STATUS" "Em andamento" "Pesquisar"
    THEN o sistema exibe lista com o resultado da pesquisa combobox "STATUS" "Em andamento"

# CN02_CT12 – Filtrar por Status do Contrato - Em aprovação
#     GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
#     WHEN pesquiso um contrato com o filtro combobox status "SIT_ESPECIAL" "Pré-Execução" "STATUS" "Em aprovação" "Pesquisar"
#     THEN o sistema exibe lista com o resultado da pesquisa combobox "STATUS" "Em aprovação"

# CN02_CT13 – Filtrar por Status do Contrato - Aprovado
#     GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
#     WHEN pesquiso um contrato com o filtro combobox status "SIT_ESPECIAL" "Pré-Execução" "STATUS" "Aprovado" "Pesquisar"
#     THEN o sistema exibe lista com o resultado da pesquisa combobox "STATUS" "Aprovado"

# CN02_CT14 – Filtrar por Status do Contrato - Indeferido
#     GIVEN que faça login no sistema    ${PERFIL.EXECUCAO_ANALISE}
#     WHEN pesquiso um contrato com o filtro combobox status "SIT_ESPECIAL" "Pré-Execução" "STATUS" "Indeferido" "Pesquisar"
#     THEN o sistema exibe lista com o resultado da pesquisa combobox "STATUS" "Indeferido"
