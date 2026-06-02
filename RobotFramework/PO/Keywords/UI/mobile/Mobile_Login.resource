*** Settings ***
Library    AppiumLibrary

**Variables***
${OTP}    1234

*** Keywords ***
Login with valid credentials and validate home screen
    # Handle permission popup
    Sleep                         5s
    AppiumLibrary.Wait Until Element Is Visible    ${allow_btn}    30s
    AppiumLibrary.Click Element    ${allow_btn}

    # Login flow
    AppiumLibrary.Click Element    ${mobile_text_field}
    AppiumLibrary.Input Text       ${mobile_number_field}    9582890924
    AppiumLibrary.Click Element    ${continue_btn}
    AppiumLibrary.Input Text       ${otp_field}    ${OTP}
    AppiumLibrary.Wait Until Element Is Visible    ${yes_btn}    30s
    AppiumLibrary.Click Element    ${yes_btn}

    # Assertion for home screen after clicking notification
    AppiumLibrary.Expect Element   ${society_section}    visible
    Sleep                          5s