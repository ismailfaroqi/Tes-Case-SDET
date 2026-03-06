*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Buka Google
    Open Browser    https://www.google.com    chrome
    Maximize Browser Window
    Sleep    3s
    Close Browser