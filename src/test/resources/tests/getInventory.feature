Feature: Test for @GET /api/inventory

  Background:
    * def jsonSchema = read('classpath:response-template.json')
    * def config = read('classpath:config.json')
    * def endpoint = config.endpoint

  Scenario: Get all items from inventory list
    Given url endpoint
    When method get
    Then status 200
    And match response.data == '#[9]'
    And match each response.data contains jsonSchema