*** Settings ***
Library    SeleniumLibrary
Resource    ../resources/login_keywords.resource
Test Setup    Open Browser    browser=edge
Test Teardown    Close Browser

*** Variables ***
${URL_HOME}    https://www.saucedemo.com
${STD_USER}    standard_user
${STD_PASSWORD}    secret_sauce
${ERROR_PLACE}    css=h3[data-test="error"]

*** Test Cases ***
Successful Login
    I navigate to the login page    ${URL_HOME}
    I Input correct credentials    ${STD_USER}    ${STD_PASSWORD}  
    I clicK on the login button
    I am logged in    ${URL_HOME}

Unsuccessful login - No Credentials
    I navigate to the login page    ${URL_HOME}
    I input no credentials
    I click on the login button
    I am able to see the expected error message    Epic sadface: Username is required    

Unsuccessful login - No Password
    I navigate to the login page    ${URL_HOME}
    Iinput only the username    ${STD_USER}
    I click on the login button
    I am able to see the expected error message    Epic sadface: Password is required    

Unsuccessful login - No Login user
    I navigate to the login page    ${URL_HOME}
    I input only the password    ${STD_PASSWORD}    
    I click on the login button
    I am able to see the expected error message    Epic sadface: Username is required        

Unsuccessful login - Wrong Username and Password
    I navigate to the login page    ${URL_HOME}
    I Input wrong credentials    wrong_user    wrong_password  
    I click on the login button
    I am able to see the expected error message    Epic sadface: Username and password do not match any user in this service