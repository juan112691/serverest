Feature: Pruebas del endpoint POST /usuarios

  Background:
    * url baseUrl
    * path 'usuarios'

  @CreateHelper
  Scenario: Registrar usuario exitosamente
    * def passedArg = karate.get('__arg')
    * def payload = passedArg ? passedArg : utils()
    Given request payload
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id == '#string'

  Scenario: Error al registrar con email duplicado
    * def user = utils()
    * call read('usuarios-post.feature@CreateHelper') user

    Given request user
    When method post
    Then status 400
    And match response.message == 'Este email já está sendo usado'

  Scenario: Error de validacion enviando body vacio
    Given request {}
    When method post
    Then status 400
    And match response == 
    """
    {
      "nome": "nome é obrigatório",
      "email": "email é obrigatório",
      "password": "password é obrigatório",
      "administrador": "administrador é obrigatório"
    }
    """