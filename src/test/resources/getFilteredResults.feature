Feature: Test for @GET /api/inventory/filter?id=

  Scenario: Get item by id (in this case, id = 3)
    Given url 'http://localhost:3100/api/inventory/filter?id=3'
    When method get
    Then status 200
    And match response ==
    """
    {
          "id": "3",
          "name": "Baked Rolls x 8",
          "image": "roll.png",
          "price": "$10"
    }
    """