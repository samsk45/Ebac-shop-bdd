# language: pt
@US-0002 @login
Funcionalidade: Login na plataforma
  Como cliente da EBAC-SHOP
  Quero fazer o login (autenticação) na plataforma
  Para visualizar meus pedidos

  Contexto:
    Dado que estou na página "Minha Conta"

  @positivo
  Cenário: Login com dados válidos
    Quando eu informo um usuário válido
    E eu informo uma senha válida
    E eu clico no botão "Login"
    Então devo ser direcionado para a tela de checkout

  @negativo
  Esquema do Cenário: Login com dados inválidos exibe alerta
    Quando eu informo o usuário "<usuario>"
    E eu informo a senha "<senha>"
    E eu clico no botão "Login"
    Então devo ver a mensagem de alerta "Usuário ou senha inválidos"
    E devo permanecer na página de login

    Exemplos:
      | usuario                 | senha         |
      | usuario_inexistente     | senhaValida@1 |
      | cliente@ebacshop.com.br | senhaErrada   |
      | usuario_inexistente     | senhaErrada   |
      |                         | senhaValida@1 |
      | cliente@ebacshop.com.br |               |
