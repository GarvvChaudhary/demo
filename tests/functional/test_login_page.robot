*** Settings ***
Resource  ../../resources/common_resources.robot
Resource  ../../resources/pages/login_page.robot
Resource  ../../resources/pages/home_page.robot

Suite Setup  Load Environment
Test Setup  Open Application
Test Teardown  Close Application

*** Test Cases ***
TC001_Login_User
    [Documentation]  Complete login process
    [Tags]  functional

    Click on account
    Signing in the user  ${USER_EMAIL}  ${USER_PWD}

TC002_Logout_functionality
    [Documentation]  Logout functionality
    [Tags]  functional

    Click on account
    Signing in the user  ${USER_EMAIL}  ${USER_PWD}
    Log out user
