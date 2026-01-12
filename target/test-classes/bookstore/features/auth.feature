Feature: Autenticação

Background:
    * def user = callonce read('create-user.feature')
    * def username = user.username
    * def password = 'Teste@1234'
    * def userId = user.userId

Scenario: Gerar token
    Given url baseUrl + '/Account/v1/GenerateToken'
    And request
    """
    {
      "userName": "#(username)",
      "password": "#(password)"
    }
    """
    When method post
    Then status 200
    And match response.token != null