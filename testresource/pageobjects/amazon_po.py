##MAPEAMENTO DOS LOCATORS E MÉTODOS DO SISTEMA DE EXTRAJUDICIAL
#FORMAS DE PASSAR OS LOCATORES
#"css:button[value='Entrar']" - css
#"id:cpf' - id" 
#"//input[@id='name'] " - xpath 
#adicionarText =     'Xbox Series S' - Forma de passar um dado fixo como uma variavel 

class menuHome:
    buttonMega   =      "(//a[text()='Mais Vendidos'])[1]"
    validaMega     =    "//h1[@id='zg_banner_text']"     
    ValidarTitulo   =   "//title"
    NomeCategoria   =   "//a[@href='/gp/bestsellers/grocery/ref=zg_bs_nav_grocery_0']"

class pesquisaproduto: 
    buttonTexto     =     "//input[@id='twotabsearchtextbox']"
    adicionarTexto =    "//input[@id='twotabsearchtextbox']"
    adicionarText =     'Xbox Series S'
    buttonPesuisa =    "//input[@id='nav-search-submit-button']"
    validaTexto =    "//span[text()='Console Xbox Series S']"
class comprarProduto:
    buttonCarrinho  =     "//span[text()='Console Xbox Series S']"
    buttonAdcCarrinho = "//input[@id='add-to-cart-button']"
    buttonProtecao = "//input[@type='submit' and contains(@class, 'a-button-input') and @aria-labelledby='attachSiNoCoverage-announce']"

class limparproduto: 
   buttonCarrinho = "//span[@id='nav-cart-count']"
   buttonClear  = "//button[@class='a-declarative' and @data-action='a-stepper-decrement' and @data-a-selector='decrement' and @aria-label='Excluir Console Xbox Series S']"