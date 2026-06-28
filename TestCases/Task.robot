*** Settings ***
Library           SeleniumLibrary


*** Variables ***

${Url}           https://robotsparebinindustries.com/
${Browser}        Chrome
${username}          id:username  
${password}          id:password  
${LoginButton}       xpath://button[@type="submit"]
${Firstname}             id:firstname  
${Lastname}              id:lastname  
${SaleTarget}        id:salestarget    
${SalesResult}           id:salesresult    
${SubmitButton}      //button[@type='submit']
${LogoutButton}      id:logout


*** Test Cases ***
Login Test
    Login Action
    Input Text    ${username}  maria
    Input Text    ${password}  thoushallnotpass
    Click Element    ${LoginButton}
    wait Until Element Is Visible    id:logout    5s
    Element Should Be Visible    id:logout 
    Input Text    ${Firstname}  uma
    Input Text    ${Lastname}  shankar
    select from list by value    ${SaleTarget}    65000
    input Text    ${SalesResult}    4
    click Element    ${SubmitButton}
    Wait Until Element Is Visible    xpath=//button[normalize-space()='Show performance']    7s
    Element Should Be Visible    xpath=//button[normalize-space()='Show performance']    3c
    click Element    ${LogoutButton}
    Close Browser


    
*** Keywords ***
Login Action
    Open Browser    ${Url}    ${Browser} 
    Maximize Browser Window  
   

