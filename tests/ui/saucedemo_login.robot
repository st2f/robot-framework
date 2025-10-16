*** Settings ***
Library    Browser
Resource   ../resources/variables.robot

*** Test Cases ***
User Can Login And Add To Cart
    New Browser    chromium    headless=true
    New Page    ${SAUCE_URL}
    Fill Text    id=user-name    ${SAUCE_USERNAME}
    Fill Text    id=password    ${SAUCE_PASSWORD}
    Click        id=login-button
    Get Text     css=.title    ==    Products
    Click        css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click        css=.shopping_cart_link
    Get Text     css=.title    ==    Your Cart
    Close Browser
