*** Settings ***
Library     RequestsLibrary
Library     Collections
Resource    ../resources/keywords.robot
Resource    ../resources/variables.robot
Suite Setup    Create Session For Reqres

*** Test Cases ***
# ========== POST /api/users ==========

Create User With Valid Data
    [Documentation]    Verify that a new user can be created with name and job
    ${response}=    Create User    ${CREATE_USER_NAME}    ${CREATE_USER_JOB}
    Response Status Should Be    ${response}    ${STATUS_CREATED}
    Response Body Value Should Be    ${response}    name    ${CREATE_USER_NAME}
    Response Body Value Should Be    ${response}    job    ${CREATE_USER_JOB}
    Response Body Should Contain Key    ${response}    id
    Response Body Should Contain Key    ${response}    createdAt

# ========== GET /api/users/{id} ==========

Get User Data Should Have Required Fields
    [Documentation]    Verify that user data contains id, email, first_name, last_name, avatar
    ${response}=    Get User By Id    ${USER_ID}
    Response Status Should Be    ${response}    ${STATUS_OK}
    ${data}=    Set Variable    ${response.json()}[data]
    Dictionary Should Contain Key    ${data}    id
    Dictionary Should Contain Key    ${data}    email
    Dictionary Should Contain Key    ${data}    first_name
    Dictionary Should Contain Key    ${data}    last_name
    Dictionary Should Contain Key    ${data}    avatar

Get User With Invalid Id Should Return 404
    [Documentation]    Verify that requesting a non-existent user returns 404
    ${response}=    Get User By Id    9999
    Response Status Should Be    ${response}    ${STATUS_NOT_FOUND}

# ========== PUT /api/users/{id} ==========

Update User Should Reflect New Values
    [Documentation]    Verify that updated name and job are reflected in the response
    ${response}=    Update User    ${USER_ID}    neo    the one
    Response Status Should Be    ${response}    ${STATUS_OK}
    Response Body Value Should Be    ${response}    name    neo
    Response Body Value Should Be    ${response}    job    the one
