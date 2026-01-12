Feature: BookStore API

Background:
    * def auth = callonce read('auth.feature')
    * def token = auth.response.token
    * def userId = auth.userId

    * def authHeader = 'Bearer ' + token
    * configure headers = { Authorization: #(authHeader) }

    Given url baseUrl + '/BookStore/v1/Books'
    When method get
    Then status 200

    * def isbn = response.books[0].isbn
    * print 'ISBN usado nos testes:', isbn


Scenario: Listar livros
    Given url baseUrl + '/BookStore/v1/Books'
    When method get
    Then status 200


Scenario: Buscar livro por ISBN
    Given url baseUrl + '/BookStore/v1/Book'
    And param ISBN = isbn
    When method get
    Then status 200


Scenario: Adicionar livro com sucesso
    Given url baseUrl + '/BookStore/v1/Books'
    And request
    """
    {
      "userId": "#(userId)",
      "collectionOfIsbns": [
        { "isbn": "#(isbn)" }
      ]
    }
    """
    When method post
    Then status 201


Scenario: Adicionar livro sem usuario valido - deve dar erro
    Given url baseUrl + '/BookStore/v1/Books'
    And request
    """
    {
      "userId": "invalido",
      "collectionOfIsbns": [
        { "isbn": "#(isbn)" }
      ]
    }
    """
    When method post
    Then status 401


Scenario: Atualizar ISBN - Com dados invalidos
    Given url baseUrl + '/BookStore/v1/Books/' + isbn
    And request
    """
    {
      "userId": "invalido",
      "isbn": "0000000000"
    }
    """
    When method put
    Then status 400

    Scenario: Atualizar ISBN com sucesso
    Given url baseUrl + '/BookStore/v1/Books/' + isbn
    And request
    """
    {
      "userId": "#(userId)",
      "isbn": "9781449331818"
    }
    """
    When method put
    Then status 200