*** Settings ***
Library    AppiumLibrary

*** Variables ***
${REMOTE_URL}    http://127.0.0.1:4723
${DEVICE_UDID}   RZCX5081QDX
${DEVICE_NAME}   Android

*** Keywords ***
Launch Mobile Application
    Open Application
    ...    ${REMOTE_URL}
    ...    platformName=Android
    ...    automationName=UiAutomator2
    ...    udid=${DEVICE_UDID}
    ...    deviceName=${DEVICE_NAME}

Launch Mobile Application Config
    Open Application
    ...    ${REMOTE_URL}
    ...    platformName=Android
    ...    automationName=UiAutomator2
    ...    udid=${DEVICE_UDID}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=com.digirealtytech.bellevie
    ...    appActivity=.ui.splash.SplashActivity   