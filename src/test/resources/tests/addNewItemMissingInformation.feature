Feature: Test for @POST /api/inventory/add

Background:
    * def config = read('classpath:config.json')
    * def endpoint = config.endpoint

Scenario: Try to add item to inventory with missing information
    Given url endpoint + 'add'
    And request
    """
    {}
    """
    When method post
    Then status 400
    And match response == 'Not all requirements are met'