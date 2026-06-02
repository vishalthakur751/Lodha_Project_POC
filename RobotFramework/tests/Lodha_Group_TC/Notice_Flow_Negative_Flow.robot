*** Settings ***
Documentation    To validate notice flow
Variables    ../../PO/Locators/UI/Web/Login.yaml
Variables    ../../PO/Locators/UI/Web/NoticePage.yaml
Variables    ../../PO/Locators/UI/mobile/Mobile_Notification.yaml
Resource    ../../PO/Keywords/UI/Web/Login.resource
Resource    ../../PO/Keywords/UI/Web/NoticePage.resource
Resource    ../../PO/Keywords/UI/mobile/Mobile_Notification.resource
Resource    ../../Mobile_Config_Setup.resource


*** Test Cases ***
Validate Web App Successful Login
     Open the browser with lodha_QA url
     Fill the login details

Create a notice to specific targeted user on web app and validate the notice created successfully
     Open notice section
     Create notice for specific targeted user
     validate the notice created successfully for specific targeted user

Open mobile app and validate the notice created through notification
    Launch Mobile Application
    Click Latest Notification
    Validate the notice details in mobile app negative flow
    




    


    


    


















    

    
    
    