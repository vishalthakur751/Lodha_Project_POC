*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${email}    surya.singh@sdettech.com
${otp}      1234

*** Keywords ***
Open the browser with lodha_QA url
    Open Browser    https://qa-community.digirealty.in/    chrome
    Maximize Browser Window

Fill the login details
    SeleniumLibrary.Input Text    ${email_ID_Input}    ${email}
    ${enabled}=    Run Keyword And Return Status    SeleniumLibrary.Element Should Be Enabled    ${common_submit_Button}
    Run Keyword If    ${enabled}    Log    Button is enabled, no action
    ...    ELSE    SeleniumLibrary.Click Element    ${tnc_Checkbox}
    SeleniumLibrary.Click Element    ${common_submit_Button}
    SeleniumLibrary.Wait Until Element Is Visible    ${sent_otp_text}
    SeleniumLibrary.Click Element    ${otp_Input_field}
    SeleniumLibrary.Input Text      ${otp_Input_field}    ${otp}
    SeleniumLibrary.Click Element   ${common_submit_Button}
    Sleep    3s