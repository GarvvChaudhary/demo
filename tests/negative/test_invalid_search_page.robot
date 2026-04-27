*** Settings ***
Resource  ../../resources/common_resources.robot
Resource  ../../resources/pages/home_page.robot
Resource    ../../resources/pages/search_page.robot

Suite Setup  Load Environment
Test Setup  Open Application
Test Teardown  Close Application

*** Test Cases ***
TC008_Search_nonExisting_product
    [Documentation]  this will search for a product
    [Tags]  functional

    Sleep    20s
    Click search icon
    Searching for wrong product
    Click search
    Sleep    15s
    Wait Until Element Is Visible    ${central_search_bar}
    Verify Search
