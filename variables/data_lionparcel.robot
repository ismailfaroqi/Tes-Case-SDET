*** Variables ***
${REMOTE_URL}       http://127.0.0.1:4723
${PLATFORM_NAME}    Android
${DEVICE_NAME}      emulator-5554
${APP_PACKAGE}      com.lionparcel.services.consumer
${APP_ACTIVITY}     com.lionparcel.services.consumer.view.main.MainActivity
${CHECK_TARIF}      xpath=//*[@text='Cek Tarif']
${PAGE_CHECK}     xpath=//android.widget.TextView[@text="Cek Tarif untuk Pengirimanmu"]
${ASAL}     xpath=//android.widget.EditText[@resource-id="com.lionparcel.services.consumer:id/edtOriginAddress"]
${SEARCH_ASAL}      xpath=//android.widget.EditText[@resource-id="com.lionparcel.services.consumer:id/edtRouteSearch"]
${KLIK_ASAL}        xpath=//android.widget.LinearLayout[@resource-id="com.lionparcel.services.consumer:id/llOriginRoute"]
${TUJUAN_ASAL}      xpath=//android.widget.EditText[@resource-id="com.lionparcel.services.consumer:id/edtDestinationAddress"]
${PILIH_TUJUAN_ASAL}        xpath=//android.widget.EditText[@resource-id="com.lionparcel.services.consumer:id/edtRouteSearch"]
${KLIK_TUJUAN_ASAL}     xpath=(//android.widget.LinearLayout[@resource-id="com.lionparcel.services.consumer:id/llDestinationRoute"])[1]

${INPUT_KG}     xpath=//android.widget.EditText[@resource-id="com.lionparcel.services.consumer:id/etWeight"]
${RESULT}       xpath=//android.widget.Button[@resource-id="com.lionparcel.services.consumer:id/btnCheckTariff"]