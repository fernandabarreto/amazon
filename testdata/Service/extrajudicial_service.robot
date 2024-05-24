*** Settings ***
Resource        ../../resources/commons/global.robot
Resource        ../DAO/extrajudicial_dao.robot


*** Keywords ***
######################### CT01, CT02 e CT03############################################
que faça login no sistema
    [Arguments]    ${PERFIL}
    Logar no sistema    ${PERFIL}
    Validar o acesso
aciono o menu do usuário
    Acessar menu do usuário
acesso o menu "${subMenu}"
    Acessar submenu    ${subMenu}
    
o sistema exibe os dados do usuário com o perfil "${dados}"
    validar dados perfil    ${dados}
    
