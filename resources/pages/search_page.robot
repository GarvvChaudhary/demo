*** Settings ***
Library  SeleniumLibrary
Resource  ../../locators/home_page_locators.robot

*** Keywords ***
Click search icon
    [Documentation]  this will click on search icon

    Click Element    ${search_icon}
    Log    CLICKS SEARCH ICON ON HOMEPAGE

Searching for product
    [Documentation]  here we search for the product

    Click Element    ${search_bar}

    Input Text    ${search_bar}    blue sneakers
    Log  SEARCH FOR THE PRODUCT

Searching for wrong product
    [Documentation]  here we search for the product

    Click Element    ${search_bar}

    Input Text    ${search_bar}    cricket ball
    Log  SEARCH FOR THE WRONG PRODUCT

Click search
    [Documentation]  searching

    Press Keys    ${search_bar}    ENTER

Verify Search
    [Documentation]  this will check for successful non existing product

    Page should contain  No results found for