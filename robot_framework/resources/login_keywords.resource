*** Settings ***
Library    SeleniumLibrary
Variables    ../variables/variables.py

*** Keywords ***
I navigate to the login page
    [Arguments]    ${URL}
    Go To    ${URL}

I Input correct credentials
    Wait Until Element Is Visible    id=user-name
    Input Text    id=user-name    ${LOGIN_DATA["correctData"]["username"]}    
    Input Text    id=password    ${LOGIN_DATA["correctData"]["password"]}    

I Input wrong credentials
    Wait Until Element Is Visible    id=user-name
    Input Text    id=user-name    ${LOGIN_DATA["wrongData"]["username"]}    
    Input Text    id=password    ${LOGIN_DATA["wrongData"]["password"]}    

I click on the login button
    Click Button    id=login-button

I am logged in
    [Arguments]    ${URL}
    ${location}    Get Location
    Should Be Equal    ${location}    ${URL}/inventory.html    

I am able to see the expected error message for no crendentials
    Wait Until Element Contains    css=h3[data-test="error"]    ${ERROR_MESSAGES["noUsername"]}

I am able to see the expected error message for no username
    Wait Until Element Contains    css=h3[data-test="error"]    ${ERROR_MESSAGES["noUsername"]}

I am able to see the expected error message for no password
    Wait Until Element Contains    css=h3[data-test="error"]    ${ERROR_MESSAGES["noPassword"]}

I am able to see the expected error message for wrong credentials
    Wait Until Element Contains    css=h3[data-test="error"]    ${ERROR_MESSAGES["wrongUsernamaAndPassword"]}

I input only the username
    Wait Until Element Is Visible    id=user-name
    Input Text    id=user-name    ${LOGIN_DATA["correctData"]["username"]}    

I input only the password
    Wait Until Element Is Visible    id=user-name
    Input Text    id=password    ${LOGIN_DATA["correctData"]["password"]}

I input no credentials
    Wait Until Element Is Visible    id=user-name