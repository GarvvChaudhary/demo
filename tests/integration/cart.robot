*** Settings ***
Library  SeleniumLibrary

*** Test Cases ***
TC005_Verify product added to cart
    Open Browser  https://gullylabs.com/  chrome

    Sleep    2s
    Click Element    xpath=//a[@href="/search"]
    Input Text    xpath=//input[@id="Search-In-Template"]    blue
    Sleep    2s

    Press Keys  xpath=//input[@id="Search-In-Template"]  RETURN
    Sleep    2s

    Click Element    xpath=//a[text()="Gully Number 001 - Syaahi Blue"]
    Sleep    2s

    ${product_name}  Get Text    xpath=//section[@id="xtitle"]
    ${product_name_lower}  Evaluate    "${product_name}".lower()
    Log To Console    ${product_name_lower}

    Click Element    xpath=//label[@data-entity-id="UK_8"]
    Sleep    2s

    Scroll Element Into View    xpath=//span[text()="Add to cart"]/parent::button
    Click Element    xpath=//span[text()="Add to cart"]/parent::button
    Sleep    5s
    Click Element    xpath=(//span[text()="Close"]/parent::button)[2]
    Sleep    2s
    Click Element    xpath=//button[@data-entity-id="CART"]
    Sleep    2s

#    ${product_name_cart}  Get Text    xpath=//span[@class="title"]/a
#    ${product_name_cart_lower}=    Evaluate    "${product_name_cart}".lower()
#    Log To Console    ${product_name_cart_lower}

# the above lines of code is not working because its giving me a empty string. the reason is because the parent tags
# of these titles are custom tags which is not interactable by xpath inside custom tags properly
# so for that we can use java script like i did for scrolling... so i googled if there is any js for getting text and it
# gave me the below code


    ${product_name_cart}    Execute Javascript  return document.querySelector('span.title a').innerText.trim()
    ${product_name_cart_lower}    Evaluate    "${product_name_cart}".lower()
    Log To Console    ${product_name_cart_lower}

    Should Contain    ${product_name_cart_lower}    ${product_name_lower}


# Evaluate is a key word in which you can use python methods in robot framework

# I have used sleep to check you can remove it in your script