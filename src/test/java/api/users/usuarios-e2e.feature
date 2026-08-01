Feature: Suite End-to-End para ciclo completo de usuario

  Background:
    * url baseUrl

  Scenario: Flujo completo CRUD de usuario
    # 1. Crear usuario
    Given path 'usuarios'
    And request utils()
    When method post
    Then status 201
    * def uid = response._id
    * def initialName = response.nome

    # 2. Consultar usuario por ID
    Given path 'usuarios', uid
    When method get
    Then status 200

    # 3. Editar usuario
    * def editBody = utils()
    * set editBody.nome = 'Usuario Editado E2E'
    Given path 'usuarios', uid
    And request editBody
    When method put
    Then status 200

    # 4. Eliminar usuario
    Given path 'usuarios', uid
    When method delete
    Then status 200

    # 5. Validar que el usuario ya no existe
    Given path 'usuarios', uid
    When method get
    Then status 400