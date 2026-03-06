*** Settings ***
Library    AppiumLibrary

*** Keywords ***

User open Lion Parcel application
    Open Application    ${REMOTE_URL}
    ...    platformName=Android
    ...    deviceName=emulator-5554
    ...    appPackage=com.lionparcel.services.consumer
    ...    appActivity=com.lionparcel.services.consumer.view.main.MainActivity
    ...    automationName=UiAutomator2
    ...    noReset=${True}

User memilih menu cek tarif
    Wait Until Element Is Visible   ${CHECK_TARIF}      10s
    Click Element    ${CHECK_TARIF}

Halaman cek tarif muncul
    Wait Until Element Is Visible  ${PAGE_CHECK}      30s
    Page Should Contain Element    ${PAGE_CHECK}

User input alamat asal
    Wait Until Element Is Visible   ${ASAL}  10s
    Click Element       ${ASAL}
    Wait Until Element Is Visible   ${SEARCH_ASAL}  10s
    Input Text    ${SEARCH_ASAL}    Kalianda
    Wait Until Element Is Visible   ${KLIK_ASAL}    5s
    Click Element       ${KLIK_ASAL}
    Wait Until Element Is Visible   ${TUJUAN_ASAL}  10s
    Click Element       ${TUJUAN_ASAL}
    Wait Until Element Is Visible   ${KLIK_TUJUAN_ASAL}     10s
    Input Text      ${PILIH_TUJUAN_ASAL}       Jakarta
    Wait Until Element Is Visible   ${KLIK_TUJUAN_ASAL}     10s
    Click Element       ${KLIK_TUJUAN_ASAL}
    Wait Until Element Is Visible       ${RESULT}   10s
    Click Element       ${RESULT}


User melihat harga ongkir
     FOR    ${i}    IN RANGE    3
    Swipe By Percent    50    90    50    10
    END