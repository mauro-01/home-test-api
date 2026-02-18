Feature: Test for @POST /api/inventory/add

Scenario: Try to add item to inventory with missing information
    Given url 'http://localhost:3100/api/inventory/add'
    And request
    """
    {
      "name": "Hawaiian",
      "image": "hawaiian.png",
      "price": "$14"
    }
    """
    When method post
    Then status 400
    And match response == 'Not all requirements are met'