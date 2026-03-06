*** Settings ***
Resource    ../resources/lionparcel_steps.robot
Resource    ../variables/data_lionparcel.robot

*** Test Cases ***
Ambil Screenshot Mobile
    Open Application    ${REMOTE_URL}
    ...    platformName=Android
    ...    deviceName=emulator-5554
    ...    appPackage=com.lionparcel.services.consumer
    ...    appActivity=com.lionparcel.services.consumer.view.main.MainActivity
    ...    automationName=UiAutomator2
    ...    noReset=${True}

Cek Tarif
    Given User open Lion Parcel application
    When User memilih menu cek tarif
    And Halaman cek tarif muncul
    And User input alamat asal
    Then User melihat harga ongkir