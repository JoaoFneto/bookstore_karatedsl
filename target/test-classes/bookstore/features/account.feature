Feature: Account API

Scenario: deve criar usuario com sucesso
    * def username = 'user_' + java.util.UUID.randomUUID()

    Given url baseUrl + '/Account/v1/User'
    And request
    """
    {
      "userName": "#(username)",
      "password": "Teste@1234"
    }
    """
    When method post
    Then status 201


Scenario: deve criar usuário com senha inválida
    Given url baseUrl + '/Account/v1/User'
    And request
    """
    {
      "userName": "user_teste",
      "password": "123"
    }
    """
    When method post
    Then status 400
