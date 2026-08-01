Feature: Pruebas del endpoint PUT /usuarios/{_id}

  Background:
    * url baseUrl
    * path 'usuarios'

  Scenario: Actualizar los datos de un usuario
    * def user = utils()
    * def createRes = call read('usuarios-post.feature@CreateHelper') user
    * def id = createRes.response._id

    * set user.nome = 'Nombre Modificado'

    Given path id
    And request user
    When method put
    Then status 200
    And match response.message == 'Registro alterado com sucesso'

  Scenario: Crear usuario via PUT cuando el id no existe (Upsert)
    * def newUser = utils()
    
    Given path 'ID_NO_EXISTENTE_999'
    And request newUser
    When method put
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'