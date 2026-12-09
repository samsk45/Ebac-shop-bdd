# language: pt
@US-0003 @checkout
Funcionalidade: Tela de cadastro - Checkout
  Como cliente da EBAC-SHOP
  Quero concluir meu cadastro
  Para finalizar minha compra

  Contexto:
    Dado que tenho produtos no carrinho
    E estou na tela de checkout

  @positivo
  Cenário: Cadastro com todos os dados obrigatórios preenchidos
    Quando eu preencho todos os campos obrigatórios marcados com asterisco
    E eu clico no botão "Finalizar compra"
    Então o cadastro deve ser concluído com sucesso
    E a compra deve ser finalizada

  @negativo
  Esquema do Cenário: E-mail com formato inválido não é permitido
    Quando eu preencho todos os campos obrigatórios
    E eu informo o e-mail "<email>"
    E eu clico no botão "Finalizar compra"
    Então devo ver uma mensagem de erro de e-mail inválido
    E a compra não deve ser finalizada

    Exemplos:
      | email              |
      | joao               |
      | joao@              |
      | joao@ebac          |
      | @ebac.com.br       |
      | joao ebac@mail.com |

  @negativo
  Esquema do Cenário: Campos obrigatórios vazios exibem mensagem de alerta
    Quando eu preencho todos os campos obrigatórios exceto "<campo>"
    E eu clico no botão "Finalizar compra"
    Então devo ver a mensagem de alerta de campo obrigatório para "<campo>"
    E a compra não deve ser finalizada

    Exemplos:
      | campo                |
      | Nome                 |
      | Sobrenome            |
      | Endereço             |
      | Cidade               |
      | CEP                  |
      | Telefone             |
      | Endereço de e-mail   |

  @negativo
  Cenário: Tentar finalizar com todos os campos vazios
    Quando eu não preencho nenhum campo
    E eu clico no botão "Finalizar compra"
    Então devo ver mensagens de alerta para todos os campos obrigatórios
    E a compra não deve ser finalizada
