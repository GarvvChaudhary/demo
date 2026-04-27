*** Settings ***
Resource  ../../resources/common_resources.robot
Resource  ../../resources/pages/login_page.robot
Resource  ../../resources/pages/home_page.robot

Suite Setup  Load Environment
Test Setup  Open Application
Test Teardown  Close Application

*** Test Cases ***
TC007_Invalid_user_login
    [Documentation]  this will login user with invalid credentials
    [Tags]  negative

    Click on account
    Invalid user login

