*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    OperatingSystem
Library    BuiltIn
Resource   ../resources/variables.robot
Suite Setup    Disable SSL Warnings

*** Keywords ***
Disable SSL Warnings
    Run Keyword    Evaluate    __import__('urllib3').disable_warnings(__import__('urllib3').exceptions.InsecureRequestWarning)

*** Variables ***
${DISABLE_SSL_WARNINGS}=    True

*** Test Cases ***
Get Users List
    Create Session    api    ${REQRES_URL}    verify=False
    ${response}=    GET On Session    api    url=/users?page=2
    Should Be Equal As Integers    ${response.status_code}    200
    Log To Console    ${response.json()}
