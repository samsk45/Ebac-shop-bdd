# language: pt
@US-0001 @produto
Funcionalidade: Configurar produto
  Como cliente da EBAC-SHOP
  Quero configurar meu produto de acordo com meu tamanho e gosto
  E escolher a quantidade
  Para depois inserir no carrinho

  Contexto:
    Dado que estou na página de um produto configurável

  @positivo
  Cenário: Adicionar ao carrinho com cor, tamanho e quantidade selecionados
    Quando eu seleciono o tamanho "S"
    E eu seleciono a cor "Orange"
    E eu informo a quantidade "2"
    E eu clico no botão "Comprar"
    Então o produto deve ser inserido no carrinho
    E o carrinho deve exibir o produto com tamanho "S", cor "Orange" e quantidade "2"

  @negativo
  Esquema do Cenário: Seleções de cor, tamanho e quantidade são obrigatórias
    Quando eu seleciono o tamanho "<tamanho>"
    E eu seleciono a cor "<cor>"
    E eu informo a quantidade "<quantidade>"
    E eu clico no botão "Comprar"
    Então o produto não deve ser inserido no carrinho
    E devo ser avisado que "<campo_pendente>" é obrigatório

    Exemplos:
      | tamanho | cor    | quantidade | campo_pendente |
      |         | Orange | 2          | tamanho        |
      | S       |        | 2          | cor            |
      | S       | Orange |            | quantidade     |
      |         |        |            | tamanho        |

  @limite
  Esquema do Cenário: Limite de 10 produtos por venda
    Quando eu seleciono o tamanho "M"
    E eu seleciono a cor "Blue"
    E eu informo a quantidade "<quantidade>"
    E eu clico no botão "Comprar"
    Então o resultado deve ser "<resultado>"

    Exemplos:
      | quantidade | resultado                                  |
      | 1          | produto inserido no carrinho               |
      | 10         | produto inserido no carrinho               |
      | 11         | produto não inserido e mensagem de limite  |
      | 20         | produto não inserido e mensagem de limite  |

  @limpar
  Cenário: Botão "Limpar" restaura o estado original das seleções
    Dado que eu selecionei o tamanho "S"
    E eu selecionei a cor "Orange"
    Quando eu clico no botão "Limpar"
    Então nenhum tamanho deve estar selecionado
    E nenhuma cor deve estar selecionada
    E a página deve voltar ao estado original
