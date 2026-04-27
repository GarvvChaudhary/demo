*** Settings ***
Library  SeleniumLibrary
Resource  ../../locators/login_page_locators.robot

*** Keywords ***
Signing in the user
    [Documentation]  this will sign in the user
    [Arguments]  ${email}  ${pwd}

    Input Text    ${login_email}    ${email}
    Log    EMAIL IS GIVEN

    Input Text    ${login_password}    ${pwd}
    Log    PASSWORD IS GIVEN

    Click Element    ${login_button}
    Log    LOGIN BUTTON IS CLICKED

    Page Should Contain    Account
    Page Should Contain    Log out

Log out user
    [Documentation]  This will log out the user

    Click Element    ${logout_button}
    Log    USER IS LOGGED OUT

Invalid user login
    [Documentation]  this will check invalid credentials

    Input Text    ${login_email}    harhs23@hotmail.com
    Log    INVALID EMAIL IS GIVEN

    Input Text    ${login_password}    ABRACADABRA
    Log    INVALID PASSWORD IS GIVEN

    Click Element    ${login_button}
    Log    LOGIN BUTTON IS CLICKED

    Page Should Contain    Incorrect email or password.



