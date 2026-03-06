*** Settings ***
Resource    ../resources/checkout_steps.robot
Resource    ../variables/data.robot

*** Test Cases ***

TC001 User login successfully
    Given User open saucedemo website
    When User input username
    And User input password
    And User click login button
    Then User should see inventory page

TC002 User add product to cart
    Given User already login
    When User click add to cart button
    Then Cart badge should increase

TC003 User checkout product
    Given Product already in cart
    When User open cart
    And User click checkout
    And User input checkout information
    And User click continue
    Then User should see checkout overview page

TC004 Order successfully created
    Given User in checkout overview page
    When User click finish button
    Then User should see order confirmation