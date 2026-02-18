Feature: Test for @POST /api/inventory/add and @GET /api/inventory/

Background:
    * def payload =
    """
    {
      "id": "12",
      "name": "Hawaiian",
      "image": "hawaiian.png",
      "price": "$14"
    }
    """

Scenario: Add new item to the inventory
    Given url 'http://localhost:3100/api/inventory/add'
    Given request payload
    When method post
    Then status 200

Scenario: Check created item persists in the inventory
    Given url 'http://localhost:3100/api/inventory/filter?id=12'
    When method get
    Then status 200
    And match response == payload