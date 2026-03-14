*** Settings ***
Resource   ../../Resource/App.resource
Resource   ../../Resource/Customers.resource
Suite Setup    Suite Init
*** Variables ***


*** Test Cases ***
TEST-1
    [Documentation]    Add First 5 Users From Json Dummy
    Add Customers    ${5}    ${USERS}
    Verify Added Customers    ${5}    ${USERS}
TEST-2
    [Documentation]    Update Users 6-10 To Json Data Dummy
    Update Customers    ${USERS}
    Verify Updated Customers    ${USERS}
TEST-3
    [Documentation]    Display User Details
    Table Logs
TEST-4
    [Documentation]    Display Users Spending and Total
    ${final_total}=    Display And Calculate User Spending
    Validate Total Spending    ${final_total}
*** Keywords ***
Suite Init
    Launch Browser
    Login User   
    ${users}    Get Users
    Set Suite Variable    ${USERS}    ${users}
    