Feature: Test for @GET /api/inventory

  Scenario: Get all items from inventory list
    Given url 'http://localhost:3100/api/inventory'
    When method get
    Then status 200
    And match response.data == '#[9]'
    And match each response.data contains
    """
    {
      id: '#string',
      name: '#string',
      image: '#string',
      price: '#string'
    }
    """