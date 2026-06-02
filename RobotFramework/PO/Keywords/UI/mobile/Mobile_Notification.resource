*** Settings ***
Library    AppiumLibrary

*** Keywords ***
Click Latest Notification
    Sleep    2s
    Open Notifications
    AppiumLibrary.Wait Until Element Is Visible    ${app_notification}    125s
    AppiumLibrary.Click Element      ${app_notification}

Validate the notice details in mobile app
    # Assert the header title is present
    AppiumLibrary.Element Should Contain Text    ${app_notification_title}       Notice Board
    # Assert first notification title
    AppiumLibrary.Element Should Contain Text    ${app_notification_title_page}  This is testing notice from SDET Tech !!
    AppiumLibrary.Close all Applications

Validate the notice details in mobile app negative flow
    # Assert the header title is present
    AppiumLibrary.Element Should Contain Text    ${app_notification_title}       Ticket Updates
    # Assert first notification title
    AppiumLibrary.Element Should Contain Text    ${app_notification_title_page}  Trial !!
    AppiumLibrary.Close all Applications