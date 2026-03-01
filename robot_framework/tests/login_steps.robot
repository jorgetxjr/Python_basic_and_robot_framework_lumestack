*** Settings ***
Library    SeleniumLibrary
Resource    ../resources/login_keywords.resource
Test Setup    Open Browser    browser=edge
Test Teardown    Close Browser

*** Variables ***
${URL_HOME}    https://www.saucedemo.com


*** Test Cases ***
Successful Login
    I navigate to the login page    ${URL_HOME}
    I Input correct credentials
    I clicK on the login button
    I am logged in    ${URL_HOME}

Unsuccessful login - No Credentials
    I navigate to the login page    ${URL_HOME}
    I input no credentials
    I click on the login button
    I am able to see the expected error message for no crendentials

Unsuccessful login - No Password
    I navigate to the login page    ${URL_HOME}
    I input only the username
    I click on the login button
    I am able to see the expected error message for no password

Unsuccessful login - No Login user
    I navigate to the login page    ${URL_HOME}
    I input only the password    
    I click on the login button
    I am able to see the expected error message for no username

Unsuccessful login - Wrong Username and Password
    I navigate to the login page    ${URL_HOME}
    I Input wrong credentials
    I click on the login button
    I am able to see the expected error message for wrong credentials