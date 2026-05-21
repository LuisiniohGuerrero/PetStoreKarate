Feature: PetStore API Testing

  Scenario: Complete pet lifecycle

    * def petId = 1001

    * def createBody =
    """
    {
      "id": #(petId),
      "name": "Kobu",
      "status": "available"
    }
    """

    Given url baseUrl
    And path 'pet'
    And request createBody
    When method POST
    Then status 200

    And match response.id == petId
    And match response.name == 'Kobu'




    Given url baseUrl
    And path 'pet', petId
    When method GET
    Then status 200

    And match response.id == petId
    And match response.status == 'available'




    * def updateBody =
    """
    {
      "id": #(petId),
      "name": "Max",
      "status": "sold"
    }
    """

    Given url baseUrl
    And path 'pet'
    And request updateBody
    When method PUT
    Then status 200

    And match response.name == 'Max'
    And match response.status == 'sold'




    Given url baseUrl
    And path 'pet/findByStatus'
    And param status = 'sold'
    When method GET
    Then status 200

    And match each response[*].status == 'sold'