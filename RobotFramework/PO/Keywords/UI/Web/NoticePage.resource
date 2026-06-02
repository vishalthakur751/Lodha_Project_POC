*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${notice_description}    This notice is created to validate the notice flow for specific targeted user
${notice_title}          This is testing notice from SDET Tech !!

*** Keywords ***
Open notice section
    Sleep    10s
    SeleniumLibrary.Wait Until Element Is Visible    ${profileLogo}    30s
    SeleniumLibrary.Click Element    ${notice_section}
    SeleniumLibrary.Wait Until Element Is Visible    ${create_notice_btn}    30s
    SeleniumLibrary.Click Element    ${create_notice_btn}
    SeleniumLibrary.Wait Until Element Is Visible    ${notice_page_header}

Create notice for specific targeted user
    SeleniumLibrary.Input Text    ${tile_input}    ${notice_title}
    SeleniumLibrary.Click Element    ${calendar_icon}
    Execute Javascript    window.scrollTo(0, 200)
    Sleep    5s
    Wait Until Keyword Succeeds    10x    1s    SeleniumLibrary.Click Element    ${upArrow}
    Wait Until Keyword Succeeds    10x    1s    SeleniumLibrary.Click Element    ${upArrow}
    SeleniumLibrary.Click Element    ${okBtn}
    SeleniumLibrary.Input Text    ${description_input}    ${notice_description}
    SeleniumLibrary.Scroll Element Into View    ${publish_btn}
    SeleniumLibrary.Click Element    ${targeted_society_dropdown}
    Wait Until Keyword Succeeds    10x    1s    SeleniumLibrary.Click Element    ${select_all_option}
    SeleniumLibrary.Click Element    ${targeted_wings_dropdown}
    Wait Until Keyword Succeeds    10x    1s    SeleniumLibrary.Click Element    ${select_all_option}
    SeleniumLibrary.Click Element    ${targeted_flats_dropdown}
    Wait Until Keyword Succeeds    10x    1s    SeleniumLibrary.Click Element    ${select_all_option}
    SeleniumLibrary.Click Element    ${targeted_residents_dropdown}
    SeleniumLibrary.Click Element    ${all_residents_option}
    Press Keys    ${targeted_residents_dropdown}    \\t
    Execute Javascript    window.scrollTo(0, document.body.scrollHeight)
    Sleep    5s
    SeleniumLibrary.Click Element    ${ptBtn}

Validate the notice created successfully for specific targeted user
    SeleniumLibrary.Wait Until Element Is Visible    ${Recent_Notice}    120s
    SeleniumLibrary.Element Text Should Be    ${Recent_Notice}    ${notice_title}
    Close Browser
    