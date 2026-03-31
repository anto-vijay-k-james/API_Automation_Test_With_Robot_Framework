*** Variables ***
${BASE_URL}           https://reqres.in
${USERS_ENDPOINT}     /api/users
${API_KEY}            %{REQRES_API_KEY}

# Create User Data
${CREATE_USER_NAME}    morpheus
${CREATE_USER_JOB}     leader

# Update User Data
${UPDATE_USER_NAME}    morpheus
${UPDATE_USER_JOB}     zion resident

# User ID for GET and PUT
${USER_ID}             2

# Expected Status Codes
${STATUS_OK}           200
${STATUS_CREATED}      201
${STATUS_NOT_FOUND}    404
