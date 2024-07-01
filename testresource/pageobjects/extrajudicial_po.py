##MAPEAMENTO DOS LOCATORS E MÉTODOS DO SISTEMA DE EXTRAJUDICIAL

def RetornaSubMenu(SUBMENU):
    subMenu = f'//*[normalize-space()="{SUBMENU}"]'
    return subMenu

class loginPO:
    campoCpf    = 'id:cpf'
    btnEntrar   = "css:button[value='Entrar']"

class menuUsuario:
    menuDrop            = "//*[@id='page-top']//button/span[1]"
    subMenuMeusDados    = "//span[@class=contains(.,'Meus dados')]"
    subMenuSair         = "//span[@class=contains(.,'Sair')]"
    subMenuMigrar       = "//span[@class=contains(.,'Migrar')]"
    subMenuAtualizar    = "//span[@class=contains(.,'Atualizar')]"
    subMenuNotificacoes = "//span[@class=contains(.,'Notificações')]"

class meusDados:
    nome    =   "(//div[@class='font-inter'])[1]"
    cpf     =   "(//div[@class='font-inter'])[2]"
    email   =   "(//div[@class='font-inter'])[3]"
    perfil  =   "(//div[@class='font-inter'])[4]"
    uta     =   "(//div[@class='font-inter'])[5]"

class filtro:
    contrato            =   "id:contrato"
    nome_participante   =   "id:nomeParticipante"
    cpf_cnpj            =   "id:cpfCnpj"
    combo_filial        =   "//span[contains(.,'Todas as filiais')]"
    combo_sit_especial  =   "//span[contains(.,'Todas as situações')]"
    combo_status              =   "//span[contains(.,'Todos os status')]"

class logo:
    poupex              =   "(//img[@alt='Logo Poupex'])[1]"
    fhe                 =   "(//img[@alt='Logo FHE'])[1]"

class combo_sit_especial:
    pre_execucao        =   "//span[@class='ng-star-inserted'][contains(.,'Pré-Execução')]"
    alienacao_fhe       =   "//span[@class='ng-star-inserted'][contains(.,'Execução Alienação Fiduciária - FHE')]"
    alienacao_poupex    =   "//span[@class='ng-star-inserted'][contains(.,'Execução Alienação Fiduciária - POUPEX')]"

class combo_status:
    em_analise          =   "//span[@class='ng-star-inserted'][contains(.,'Em análise')]"
    em_andamento        =   "//span[@class='ng-star-inserted'][contains(.,'Em andamento')]"
    em_aprovacao        =   "//span[@class='ng-star-inserted'][contains(.,'Em aprovação')]"
    aprovado            =   "//span[@class='ng-star-inserted'][contains(.,'Aprovado')]"
    indeferido          =   "//span[@class='ng-star-inserted'][contains(.,'Indeferido')]"