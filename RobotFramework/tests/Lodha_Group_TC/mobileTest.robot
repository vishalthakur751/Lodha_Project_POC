*** Settings ***
Library    AppiumLibrary

*** Variables ***
${REMOTE_URL}    http://127.0.0.1:4723
${DEVICE_UDID}   RZCX5081QDX
${DEVICE_NAME}   Android

*** Test Cases ***
Click Latest Notification
    # Start Appium session (no appPackage/appActivity so notification click launches app)
    Open Application
    ...    ${REMOTE_URL}
    ...    platformName=Android
    ...    automationName=UiAutomator2
    ...    udid=${DEVICE_UDID}
    ...    deviceName=${DEVICE_NAME}

    # Open notification drawer
    Open Notifications

    # Click the most recent notification row
    # Wait until BelleVie notification is visible
    Wait Until Element Is Visible    xpath=//android.widget.FrameLayout[@resource-id='com.android.systemui:id/expandableNotificationRow'][.//android.widget.TextView[@resource-id='android:id/text' and contains(@text,'SDET Tech')]]   75s

    # Click the BelleVie notification row (no index, filtered by text)
    Click Element    xpath=//android.widget.FrameLayout[@resource-id='com.android.systemui:id/expandableNotificationRow'][.//android.widget.TextView[@resource-id='android:id/text' and contains(@text,'SDET Tech')]]

    #Click Element    xpath=(//android.widget.FrameLayout[@resource-id='com.android.systemui:id/expandableNotificationRow'])[1]
    sleep    5s
    # Assert the header title is present
    Element Should Contain Text    id=com.digirealtytech.bellevie:id/tv_title    Notice Board

    # Assert first notification title
    Element Should Contain Text    id=com.digirealtytech.bellevie:id/tv_title_page    This is testing notice from SDET Tech !!

