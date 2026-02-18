Feature: Test for @POST /api/inventory/add

  Background:
    * url 'http://localhost:3100/api/inventory/add'
    * def payload =
    """
    {
      "id": "11",
      "name": "Hawaiian",
      "image": "hawaiian.png",
      "price": "$14"
    }
    """

  Scenario: Add new item to the inventory
    Given request payload
    When method post
    Then status 200

  Scenario: Verify that duplicate payload returns an error
    Given request payload
    When method post
    Then status 400