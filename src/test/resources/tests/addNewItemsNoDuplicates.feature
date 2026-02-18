Feature: Test for @POST /api/inventory/add

  Background:
    * def config = read('classpath:config.json')
    * def endpoint = config.endpoint
    * def generator = function(){return Math.floor(Math.random() * 90 + 10).toString()}
    * def randomId = callonce generator

    * def payload =
    """
    {
      "id": "#(randomId)",
      "name": "Hawaiian",
      "image": "hawaiian.png",
      "price": "$14"
    }
    """

  Scenario: Add new item to the inventory
    Given url endpoint + 'add'
    And request payload
    When method post
    Then status 200

  Scenario: Verify that duplicate payload returns an error
    Given url endpoint + 'add'
    And request payload
    When method post
    Then status 400