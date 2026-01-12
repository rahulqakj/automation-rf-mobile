*** Settings ***
Documentation    Test Suite for Login and Logout Functionality
Library          AppiumLibrary

*** Variables ***
${APPIUM_SERVER}         http://127.0.0.1:4723
${APP_PACKAGE}           com.saucelabs.mydemoapp.rn
${APP_ACTIVITY}          com.saucelabs.mydemoapp.rn.MainActivity
${VALID_USERNAME}        bob@example.com
${VALID_PASSWORD}        10203040
${INVALID_USERNAME}      invalid@test.com
${INVALID_PASSWORD}      wrongpassword

*** Test Cases ***
TC_LOGIN_001 - Login With Valid Credentials
    [Documentation]    Verify user can login with valid credentials
    [Tags]    positive    login    critical
    Open App And Dismiss Dialogs
    Navigate To Login
    Input Login Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Click Element    accessibility_id=Login button
    Sleep    3s
    Verify User Is Logged In
    [Teardown]    Close Application

TC_LOGIN_002 - Login With Invalid Credentials
    [Documentation]    Verify error message is displayed for invalid credentials
    [Tags]    negative    login
    Open App And Dismiss Dialogs
    Navigate To Login
    Input Login Credentials    ${INVALID_USERNAME}    ${INVALID_PASSWORD}
    Click Element    accessibility_id=Login button
    Sleep    2s
    Wait Until Element Is Visible    accessibility_id=generic-error-message    timeout=10
    [Teardown]    Close Application

TC_LOGIN_003 - Login With Empty Username
    [Documentation]    Verify error message is displayed when username is empty
    [Tags]    negative    login
    Open App And Dismiss Dialogs
    Navigate To Login
    Clear Text    accessibility_id=Username input field
    Clear Text    accessibility_id=Password input field
    Input Text    accessibility_id=Password input field    ${VALID_PASSWORD}
    Click Element    accessibility_id=Login button
    Sleep    2s
    Wait Until Element Is Visible    accessibility_id=Username-error-message    timeout=10
    [Teardown]    Close Application

TC_LOGIN_004 - Login With Empty Password
    [Documentation]    Verify error message is displayed when password is empty
    [Tags]    negative    login
    Open App And Dismiss Dialogs
    Navigate To Login
    Clear Text    accessibility_id=Username input field
    Clear Text    accessibility_id=Password input field
    Input Text    accessibility_id=Username input field    ${VALID_USERNAME}
    Click Element    accessibility_id=Login button
    Sleep    2s
    Wait Until Element Is Visible    accessibility_id=Password-error-message    timeout=10
    [Teardown]    Close Application

TC_LOGOUT_001 - Logout Successfully After Login
    [Documentation]    Verify user can logout after successful login
    [Tags]    positive    logout    critical
    Open App And Dismiss Dialogs
    Navigate To Login
    Input Login Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Click Element    accessibility_id=Login button
    Sleep    3s
    Perform Logout
    Verify User Is Logged Out
    [Teardown]    Close Application

*** Keywords ***
Open App And Dismiss Dialogs
    [Documentation]    Opens the application and dismisses any popup dialogs
    Open Application    ${APPIUM_SERVER}
    ...    platformName=Android
    ...    deviceName=emulator-5554
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=UiAutomator2
    ...    noReset=true
    ...    autoGrantPermissions=true
    Sleep    5s
    Dismiss Popup Dialogs

Dismiss Popup Dialogs
    [Documentation]    Dismisses any OK button dialogs that may appear
    FOR    ${i}    IN RANGE    3
        ${ok_exists}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    xpath=//*[@resource-id="android:id/button1"]    timeout=2
        Run Keyword If    ${ok_exists}    Click Element    xpath=//*[@resource-id="android:id/button1"]
        Run Keyword If    ${ok_exists}    Sleep    1s
        Exit For Loop If    not ${ok_exists}
    END

Navigate To Login
    [Documentation]    Navigates to login page, handles logout if already logged in
    ${already_on_login}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    accessibility_id=Username input field    timeout=3
    Return From Keyword If    ${already_on_login}
    Wait Until Element Is Visible    accessibility_id=open menu    timeout=15
    Click Element    accessibility_id=open menu
    Sleep    2s
    ${is_logged_in}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    accessibility_id=menu item log out    timeout=3
    Run Keyword If    ${is_logged_in}    Perform Logout From Menu
    ${on_login_screen}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    accessibility_id=Username input field    timeout=5
    Return From Keyword If    ${on_login_screen}
    ${menu_visible}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    accessibility_id=open menu    timeout=5
    Run Keyword If    ${menu_visible}    Click Element    accessibility_id=open menu
    Run Keyword If    ${menu_visible}    Sleep    2s
    Wait Until Element Is Visible    accessibility_id=menu item log in    timeout=10
    Click Element    accessibility_id=menu item log in
    Sleep    2s

Input Login Credentials
    [Documentation]    Clears and inputs username and password
    [Arguments]    ${username}    ${password}
    Clear Text    accessibility_id=Username input field
    Input Text    accessibility_id=Username input field    ${username}
    Clear Text    accessibility_id=Password input field
    Input Text    accessibility_id=Password input field    ${password}

Verify User Is Logged In
    [Documentation]    Verifies user is logged in by checking logout option in menu
    Click Element    accessibility_id=open menu
    Sleep    2s
    Wait Until Element Is Visible    accessibility_id=menu item log out    timeout=10

Verify User Is Logged Out
    [Documentation]    Verifies user is logged out by checking login option in menu
    Click Element    accessibility_id=open menu
    Sleep    2s
    Wait Until Element Is Visible    accessibility_id=menu item log in    timeout=10

Perform Logout
    [Documentation]    Performs logout from current logged in state
    Click Element    accessibility_id=open menu
    Sleep    2s
    Wait Until Element Is Visible    accessibility_id=menu item log out    timeout=10
    Click Element    accessibility_id=menu item log out
    Sleep    1s
    Click Element    xpath=//*[@resource-id="android:id/button1"]
    Sleep    2s
    Dismiss Popup Dialogs

Perform Logout From Menu
    [Documentation]    Performs logout when menu is already open
    Click Element    accessibility_id=menu item log out
    Sleep    1s
    Click Element    xpath=//*[@resource-id="android:id/button1"]
    Sleep    2s
    Dismiss Popup Dialogs
