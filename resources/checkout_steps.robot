*** Settings ***
Library    SeleniumLibrary

*** Keywords ***

User open saucedemo website
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --disable-notifications
    Call Method    ${options}    add_argument    --disable-infobars
    Call Method    ${options}    add_argument    --disable-save-password-bubble
    Call Method    ${options}    add_argument    --incognito
    Open Browser    ${URL}    ${BROWSER}    options=${options}
    Maximize Browser Window

User input username
    Input Text    id=user-name    ${USERNAME}

User input password
    Input Text    id=password    ${PASSWORD}

User click login button
    Click Button    id=login-button

User should see inventory page
    Location Should Contain    inventory
    Close Browser

User already login
    User open saucedemo website
    User input username
    User input password
    User click login button

User click add to cart button
    Click Button    id=add-to-cart-sauce-labs-backpack

Cart badge should increase
    Element Text Should Be    class=shopping_cart_badge    1
    Close Browser

Product already in cart
    User already login
    User click add to cart button

User open cart
    Click Element    class=shopping_cart_link

User click checkout
    Click Button    id=checkout

User input checkout information
    Input Text    id=first-name    John
    Input Text    id=last-name    Doe
    Input Text    id=postal-code    12345

User click continue
    Click Button    id=continue

User should see checkout overview page
    Location Should Contain    checkout-step-two
    Close Browser

User in checkout overview page
    Product already in cart
    User open cart
    User click checkout
    User input checkout information
    User click continue

User click finish button
    Click Button    id=finish

User should see order confirmation
    Page Should Contain    Thank you for your order
