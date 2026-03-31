*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   variables.robot

*** Keywords ***
Create Session For Reqres
    ${headers}=    Create Dictionary    x-api-key=${API_KEY}
    Create Session    reqres    ${BASE_URL}    headers=${headers}    verify=${True}

Create User
    [Arguments]    ${name}    ${job}
    ${body}=    Create Dictionary    name=${name}    job=${job}
    ${response}=    POST On Session    reqres    ${USERS_ENDPOINT}    json=${body}
    RETURN    ${response}

Get User By Id
    [Arguments]    ${id}
    ${response}=    GET On Session    reqres    ${USERS_ENDPOINT}/${id}    expected_status=any
    RETURN    ${response}

Update User
    [Arguments]    ${id}    ${name}    ${job}
    ${body}=    Create Dictionary    name=${name}    job=${job}
    ${response}=    PUT On Session    reqres    ${USERS_ENDPOINT}/${id}    json=${body}
    RETURN    ${response}

Response Status Should Be
    [Arguments]    ${response}    ${expected_status}
    Should Be Equal As Strings    ${response.status_code}    ${expected_status}

Response Body Should Contain Key
    [Arguments]    ${response}    ${key}
    Dictionary Should Contain Key    ${response.json()}    ${key}

Response Body Value Should Be
    [Arguments]    ${response}    ${key}    ${expected_value}
    ${json}=    Set Variable    ${response.json()}
    Should Be Equal As Strings    ${json}[${key}]    ${expected_value}
