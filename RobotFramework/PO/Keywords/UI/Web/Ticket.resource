*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${notice_description}    This notice is created to validate the notice flow for specific targeted user
${notice_title}          This is testing notice from SDET Tech !!

*** Keywords ***
Open ticket section web
    SeleniumLibrary.Wait Until Element Is Visible    ${profileLogo}    30s
    SeleniumLibrary.Click Element    xpath://span[text()='Ticket']
    SeleniumLibrary.Wait Until Element Is Visible    xpath://a[text()=' View Tickets ']    30s
    SeleniumLibrary.Click Element    xpath://a[text()=' View Tickets ']
    SeleniumLibrary.Wait Until Element Is Visible    id=view-ticket-export-btn      30s
    Sleep    3s
Take action on the created ticket on admin web portal
    SeleniumLibrary.Click Element    xpath=//a[text()=' ${Ticket_ID} ']
    SeleniumLibrary.Wait Until Element Is Visible    xpath://button[text()='Update Status']    30s
    SeleniumLibrary.Click Element    xpath://button[text()='Update Status']
    SeleniumLibrary.Wait Until Element Is Visible    xpath://select[@test-id="ticket-details-update-modal-status-select"]    30s
    SeleniumLibrary.Select From List By Value    xpath://select[@test-id="ticket-details-update-modal-status-select"]    Resolved
    SeleniumLibrary.Wait Until Element Is Visible    xpath://textarea[@placeholder="Enter comment"]    30s
    SeleniumLibrary.Input Text    xpath://textarea[@placeholder="Enter comment"]    Ticket resolved successfully for SDET Tech    
    ${webEle}=    SeleniumLibrary.Get Webelement    xpath://button[text()='Update']
    SeleniumLibrary.Execute JavaScript    arguments[0].scrollIntoView({block:'center', inline:'center'});    ARGUMENTS    ${webEle}
    SeleniumLibrary.Execute JavaScript    arguments[0].focus();    ARGUMENTS    ${webEle}
    SeleniumLibrary.Click Element    xpath://button[text()='Update']
    

validate the action taken successfully for specific targeted user
    #Assertion to validate the ticket status updated successfully
    SeleniumLibrary.Wait Until Element Is Visible    xpath://b[text()='Resolved']   30s
    SeleniumLibrary.Wait Until Element Is Visible    //div[@class="heading-elements details-close-icon"]    30s
    SeleniumLibrary.Click Element    //div[@class="heading-elements details-close-icon"]
    










    
