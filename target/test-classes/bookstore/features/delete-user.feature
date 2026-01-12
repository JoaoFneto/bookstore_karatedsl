Feature: Deletar usuario da API

Background:
    * def authData = callonce read('auth.feature')
    * def token = authData.response.token
    * def userId = authData.userId

Scenario: deve deletar usuario com sucesso

    Given url baseUrl + '/Account/v1/User/' + userId
    And header Authorization = 'Bearer ' + token
    When method delete
    Then status 204

Scenario: Tentar deletar sem token - deve dar erro
    Given url baseUrl + '/Account/v1/User/' + userId
    When method delete
    Then status 401