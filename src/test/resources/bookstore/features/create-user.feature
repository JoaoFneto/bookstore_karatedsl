Feature: Criar usuario

Scenario: deve criar usuario com sucesso
    * def username = 'user_' + java.util.UUID.randomUUID()
    * def password = 'Teste@1234'

    Given url baseUrl + '/Account/v1/User'
    And request
    """
    {
      "userName": "#(username)",
      "password": "#(password)"
    }
    """
    When method post
    Then status 201
    * def userId = response.userID