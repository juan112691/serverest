Feature: Pruebas del endpoint DELETE /usuarios/{_id}

  Background:
    * url baseUrl
    * path 'usuarios'

  Scenario: Eliminar un usuario por id
    * def user = utils()
    * def res = call read('usuarios-post.feature@CreateHelper') user
    * def userId = res.response._id

    Given path userId
    When method delete
    Then status 200
    And match response.message == 'Registro excluído com sucesso'

  Scenario: Intentar eliminar un id inexistente
    Given path 'NON_EXISTENT_ID'
    When method delete
    Then status 200
    And match response.message == 'Nenhum registro excluído'