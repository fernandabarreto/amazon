*** Settings ***
Resource        ../../resources/commons/global.robot
Resource        ../DAO/extrajudicial_dao.robot


*** Keywords ***
################################### TODOS OS CENÁRIOS ###################################
que faça login no sistema
    [Arguments]    ${PERFIL}
    Logar no sistema    ${PERFIL}
    Validar o acesso
#################################### CT's CENÁRIO 01 ####################################
aciono o menu do usuário
    Acessar menu do usuário
acesso o menu "${subMenu}"
    Acessar submenu    ${subMenu}
    
o sistema exibe os dados do usuário com o perfil "${dados}"
    validar dados perfil    ${dados}
    
#################################### CT's CENÁRIO 02 ####################################
pesquiso um contrato com o filtro "${filtro}” "${botao}"
    filtrar pelo campo    ${filtro}
    clicar no botão       ${botao}

pesquiso um contrato com o filtro combobox "${filtro_combo}" "${opcao}" "${botao}"
    filtrar pela combo    ${filtro_combo}
    selecionar opcao      ${opcao}
    clicar no botão       ${botao}

pesquiso um contrato com o filtro combobox status "${filtro_combo}" "${opcao}" "${combo_status}" "${opcao_status}" "${botao}"
    filtrar pela combo        ${filtro_combo}
    selecionar opcao          ${opcao}
    filtrar pela combo        ${combo_status}
    selecionar opcao status   ${opcao_status}
    clicar no botão           ${botao}
o sistema exibe lista com o resultado da pesquisa "${coluna}"
    resultado da pesquisa    ${coluna}

o sistema exibe lista com o resultado da pesquisa combobox "${coluna}" "${opcao}"
    resultado da pesquisa combo    ${coluna}    ${opcao}
    
