*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://reqres.in
${API_KEY}      reqres_44ef1c79d9284638ab120a9282fbae5f

*** Keywords ***
User set API endpoint
    ${headers}=    Create Dictionary
    ...     x-api-key=${API_KEY}
    ...     Content-Type=application/json
    Create Session    reqres    ${BASE_URL}    headers=${headers}   verify=true

User send GET request for single user with id ${id}
    ${response}=    GET On Session    reqres    /api/users/${id}
    Log    ${response.status_code}
    Log    ${response.text}
    Set Test Variable    ${response}

User send POST request to create user "${name}" with job "${job}"
    ${body}=    Create Dictionary    name=${name}    job=${job}
    ${response}=    POST On Session    reqres    /api/users    json=${body}
    Set Test Variable    ${response}

Response status code should be ${expected_status}
    Should Be Equal As Integers    ${response.status_code}    ${expected_status}

Response should contain user id ${id}
    ${data}=    Get From Dictionary    ${response.json()}    data
    ${user_id}=    Get From Dictionary    ${data}    id
    Should Be Equal As Integers    ${user_id}    ${id}

Response should contain name "${expected_name}"
    ${name}=    Get From Dictionary    ${response.json()}    name
    Should Be Equal    ${name}    ${expected_name}