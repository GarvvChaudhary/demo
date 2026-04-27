*** Settings ***
Library  SeleniumLibrary
Resource  ../../locators/home_page_locators.robot

*** Keywords ***
Click on account
    [Documentation]  this will be used to click elements

    Wait Until Element Is Visible    ${account}
    Click Element    ${account}
    Log    TAKES YOU TO MY ACCOUNT