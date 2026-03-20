@Login @Regression
Feature: Validación de Autenticación y Tokens
Como usuario del sistema, quiero iniciar sesión para obtener un token de autenticación

  Background:
    * url baseUrl
    * def defaultPass = 'pass1234'

  @Smoke
  Scenario: Login exitoso con usuario dinámico
    * def registro = call read('validar_crear_usuario.feature@Create')
    * def email = registro.newUser

    Given path 'login'
    And request { username: '#(email)', password: '#(defaultPass)' }
    When method post
    Then status 200
    And match response contains 'Auth_token:'
    And match response == '#string'

  @Negative
  Scenario Outline: Validaciones de seguridad y campos obligatorios
    Given path 'login'
    And request { username: '#(username)', password: '#(password)' }
    When method post
    Then status 200
    And match response.errorMessage == esperado

    Examples:
      | username         | password   | esperado             |
      | 'invalido'       | '123'      | User does not exist. |
      | null             | 'pass1234' | Wrong password.      |
      | 'user@gmail.com' | null       | User does not exist. |