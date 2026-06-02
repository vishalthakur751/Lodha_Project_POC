*** Settings ***
Library    AppiumLibrary
Library    Collections
Library    String

**Keywords***
Open ticket section
    AppiumLibrary.Wait Until Element Is Visible    ${select_society_dropdown}    30s
    AppiumLibrary.Click Element    ${select_society_dropdown}
    AppiumLibrary.Wait Until Element Is Visible    ${society_option}    30s
    AppiumLibrary.Click Element    ${society_option}

    AppiumLibrary.Wait Until Element Is Visible    ${shortcuts_section}    30s
    AppiumLibrary.Click Element    ${shortcuts_section}
    Sleep    3s
    AppiumLibrary.Click Element    android=new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().text("Tickets"))
    
Create ticket for specific targeted user
    
    ${is_visible}=    Run Keyword And Return Status    AppiumLibrary.Wait Until Element Is Visible    ${raise_ticket_option}    5s
    Run Keyword If    ${is_visible}    AppiumLibrary.Click Element    ${raise_ticket_option}
    Run Keyword Unless    ${is_visible}    AppiumLibrary.Click Element    ${add_btn}
    # Wait and select Area
    AppiumLibrary.Wait Until Element Is Visible    ${select_area_dropdown}    30s
    AppiumLibrary.Click Element    ${select_area_dropdown}
    AppiumLibrary.Wait Until Element Is Visible    ${my_apartment_option}    30s
    AppiumLibrary.Click Element    ${my_apartment_option}
    # Wait and select Category
    AppiumLibrary.Wait Until Element Is Visible    ${select_category_dropdown}    30s
    AppiumLibrary.Click Element    ${select_category_dropdown}
    AppiumLibrary.Wait Until Element Is Visible    ${AirConditioning_option}    30s
    AppiumLibrary.Click Element    ${AirConditioning_option}
    # Wait and select Sub‑Category
    AppiumLibrary.Wait Until Element Is Visible    ${sub_category_dropdown}    30s
    AppiumLibrary.Click Element    ${sub_category_dropdown}
    AppiumLibrary.Wait Until Element Is Visible    ${AC_leaking_option}    30s
    AppiumLibrary.Click Element    ${AC_leaking_option}
    # Enter description
    AppiumLibrary.Wait Until Element Is Visible    ${description_field}    30s
    AppiumLibrary.Input Text    ${description_field}    This is a test ticket description added by SDET Tech
    # Click Submit
    AppiumLibrary.Wait Until Element Is Visible    ${submit_btn}    30s
    AppiumLibrary.Click Element    ${submit_btn}
    
validate the ticket created successfully for specific targeted user
    Sleep    5s
    ${popup_text}=    AppiumLibrary.Get Text    ${ticket_popup}
    @{Full_List}=    String.Split String    ${popup_text}    :
    @{Ticket_ID_Part}=    String.Split String    ${Full_List}[1]    has
    ${Ticket_ID}=    Set Variable    ${Ticket_ID_Part}[0]
    ${Ticket_ID}=   String.Strip String    ${Ticket_ID}
    Set Global Variable    ${Ticket_ID} 
    sleep    2s
    AppiumLibrary.Wait Until Element Is Visible    ${Acknowledge_btn}    30s
    AppiumLibrary.Click Element    ${Acknowledge_btn}
    
Open the ticket resolved trigerred notification
    Open Notifications
    AppiumLibrary.Wait Until Element Is Visible    ${ticket_resolved_notification}    30s
    AppiumLibrary.Click Element    ${ticket_resolved_notification}
    
validate the ticket status updated successfully on mobile app for specific targeted user
    ${status_text}=    AppiumLibrary.Get Text    ${ticket_status}
    Should Be Equal    ${status_text}    RESOLVED
    Log To Console    Ticket status validated as: ${status_text}
    AppiumLibrary.Close all Applications
    