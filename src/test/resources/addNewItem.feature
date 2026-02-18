Feature: Test for @POST /api/inventory/add

Scenario: Add new item to the inventory
    Given url 'http://localhost:3100/api/inventory/add'
    And request
    """
    {
      "id": "10",
      "name": "Hawaiian",
      "image": "hawaiian.png",
      "price": "$14"
    }
    """
    When method post
    Then status 200