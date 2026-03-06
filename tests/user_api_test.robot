*** Settings ***
Resource    ../resources/user_api_steps.robot

*** Test Cases ***
GET Single User
    Given User set API endpoint
    When User send GET request for single user with id 2
    Then Response status code should be 200
    And Response should contain user id 2

POST Create User
    Given User set API endpoint
    When User send POST request to create user "morpheus" with job "leader"
    Then Response status code should be 201
    And Response should contain name "morpheus"