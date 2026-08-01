Feature: Pruebas del endpoint GET /usuarios

  Background:
    * url baseUrl
    * path 'usuarios'
    * def userSchema = { nome: '#string', email: '#string', password: '#string', administrador: '#string', _id: '#string' }

  Scenario: Listar todos los usuarios
    When method get
    Then status 200
    And match response.quantidade == '#number'
    And match response.usuarios == '#[] userSchema'

  Scenario: Consultar usuario existente por _id
    * def userData = utils()
    * def created = call read('usuarios-post.feature@CreateHelper') userData
    * def targetId = created.response._id

    Given path targetId
    When method get
    Then status 200
    And match response._id == targetId
    And match response.email == userData.email

  Scenario: Error al buscar un id no registrado
    Given path 'INVALID_ID_12345'
    When method get
    Then status 400