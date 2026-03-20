@Signup @Regression
Feature: Validación de Registro de Usuarios
Como usuario del sistema, quiero registrarme para acceder

  Background:
    * url baseUrl
    * def defaultPass = 'pass1234'

  @Create @Smoke
  Scenario: Crear un usuario único con datos válidos
    * def uniqueId = java.lang.System.currentTimeMillis()
    * def newUser = 'user_' + uniqueId + '@gmail.com'

    Given path 'signup'
    And request { username: '#(newUser)', password: '#(defaultPass)' }
    When method post
    Then status 200
    And match response.trim() == '""'
    And match response.length == 3

  @Negative
  Scenario Outline: Validaciones de registro negativo - <caso>
    Given path 'signup'
    And request { username: '##(user)', password: '##(pass)' }
    When method post
    Then status 200
    And match response.errorMessage == '<errorEsperado>'

    Examples:
      | read('data/dataError.json') |