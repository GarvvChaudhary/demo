*** Settings ***
Resource  ../../resources/common_resources.robot
Resource  ../../resources/pages/home_page.robot
Resource    ../../resources/pages/search_page.robot

Suite Setup  Load Environment
Test Setup  Open Application
Test Teardown  Close Application

*** Test Cases ***
TC003_Search_product
    [Documentation]  this will search for a product
    [Tags]  functional

    Click search icon
    Searching for product
    Click search
    Sleep    5s