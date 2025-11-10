# language: es
@posts
Feature: Validaciones de Posts API
  Como usuario de la API
  Quiero validar los endpoints de posts
  Para asegurarme de que funcionan correctamente

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  @positive @api
  Scenario: TC02 - Obtener un post específico (200 OK)
    Given path '/posts/1'
    When method GET
    Then status 200
    And match response.id == 1
    And match response.userId == 1

  @positive @api
  Scenario: TC03 - Crear post exitoso (201 Created)
    Given path '/posts'
    And request { title: 'Mi primer post', body: 'Este es el contenido del post.', userId: 1 }
    When method POST
    Then status 201
    And match response.title == 'Mi primer post'
    And match response.id == 101

  @positive @api
  Scenario: TC04 - Crear post con datos mínimos (201 Created)
    Given path '/posts'
    And request { userId: 1 }
    When method POST
    Then status 201
    And match response.id == 101

  @positive @api
  Scenario: TC05 - Actualizar post existente (200 OK)
    Given path '/posts/1'
    And request { id: 1, title: 'Título reemplazado', body: 'Nuevo contenido completo.', userId: 1 }
    When method PUT
    Then status 200
    And match response.title == 'Título reemplazado'

  @negative @api
  Scenario: TC06 - Actualizar post inexistente (500 Internal Server Error)
    Given path '/posts/9999'
    And request { id: 9999, title: 'No existe', body: 'Nada', userId: 1 }
    When method PUT
    Then status 500

  @positive @api
  Scenario: TC07 - Modificar título de un post (200 OK)
    Given path '/posts/1'
    And request { title: 'Solo cambio el título' }
    When method PATCH
    Then status 200
    And match response.title == 'Solo cambio el título'

  @positive @api
  Scenario: TC08 - Modificar post con PATCH (200 OK)
    Given path '/posts/1'
    And request { body: 'Nuevo contenido actualizado' }
    When method PATCH
    Then status 200
    And match response.body == 'Nuevo contenido actualizado'

  @positive @api
  Scenario: TC09 - Eliminar post existente (200 OK)
    Given path '/posts/1'
    When method DELETE
    Then status 200

  @positive @api
  Scenario: TC10 - Validar estructura de un post (200 OK)
    Given path '/posts/1'
    When method GET
    Then status 200
    And match response contains { userId: '#number', id: '#number', title: '#string', body: '#string' }
