*** Settings ***
Documentation    To validate ticket lifecycle flow
Variables    ../../PO/Locators/UI/Web/Login.yaml
Variables    ../../PO/Locators/UI/Web/NoticePage.yaml
Variables    ../../PO/Locators/UI/mobile/Mobile_Notification.yaml
Variables    ../../PO/Locators/UI/mobile/Mobile_Login.yaml
Variables    ../../PO/Locators/UI/mobile/Mobile_Ticket.yaml
Resource    ../../PO/Keywords/UI/Web/Login.resource
Resource    ../../PO/Keywords/UI/Web/NoticePage.resource
Resource    ../../PO/Keywords/UI/mobile/Mobile_Notification.resource
Resource    ../../PO/Keywords/UI/mobile/Mobile_Login.resource
Resource    ../../PO/Keywords/UI/mobile/Mobile_Ticket.resource
Resource    ../../PO/Keywords/UI/Web/Ticket.resource
Resource    ../../Mobile_Config_Setup.resource


*** Test Cases ***
Validate Mobile App Successful Login
    Launch Mobile Application Config
    Login with valid credentials and validate home screen

Create a ticket on mobile app and validate the ticket created successfully
    Open ticket section
    Create ticket for specific targeted user
    validate the ticket created successfully for specific targeted user

Take Action on the created ticket on admin web portal and validate the action taken successfully
    Open the browser with lodha_QA url
    Fill the login details
    Open ticket section web
    Take action on the created ticket on admin web portal
    validate the action taken successfully for specific targeted user

Open the generated notofication on mobile app for the created ticket and validate the ticket status updated successfully on mobile app for specific targeted user
    Launch Mobile Application  
    Open the ticket resolved trigerred notification
    validate the ticket status updated successfully on mobile app for specific targeted user
    








    


















    

    
    
    