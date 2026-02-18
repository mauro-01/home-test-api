Feature: Test for @GET /api/inventory/filter?id=

  Background:
    * def jsonSchema = read('classpath:response-template.json')
    * def config = read('classpath:config.json')
    * def endpoint = config.endpoint

  Scenario: Get item by id (in this case, id = 3)
    Given url endpoint + 'filter?id=3'
    When method get
    Then status 200
    And match response contains jsonSchema
    And match response ==
    """
    {
          "id": "3",
          "name": "Baked Rolls x 8",
          "image": "roll.png",
          "price": "$10"
    }
    """