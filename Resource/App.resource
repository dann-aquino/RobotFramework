*** Settings ***
Library    SeleniumLibrary
Variables  ../Variables/loginpage.py    
Variables  ../Variables/common.py
Library    ../Libraries/CommonLibrary.py

*** Variables ***
${URL}    https://marmelab.com/react-admin-demo
@{sales_submenu}    Orders    Invoices
@{catalog_submenu}    Posters    Categories
@{customers_submemu}    Customers    Segments
&{MENU}    Sales=${sales_submenu}    Catalog=${catalog_submenu}    Customers=${customers_submemu}
${USERS}

*** Keywords ***
Launch Browser
    [Arguments]    ${url}=${URL}
    Open Browser    ${url}    chrome    options=add_argument("--start-maximized");
    Wait Until Element Is Visible    ${login_txt_password}

Login User
    [Arguments]    ${username}=demo    ${password}=demodjklasdkjhsakhdsahkjdsakjhdsakjhdaskjh
    Input Text    ${login_txt_username}   ${username}
    Input Text    ${login_txt_password}   ${password}
    Capture Page Screenshot
    Click Button    //button[@type="submit"]
    Wait Until Element Is Visible    ${main_content}

Get Parent
    [Arguments]    ${sub_menu}
        FOR    ${key}    IN    @{MENU.keys()}
            Return From Keyword If    "${sub_menu}" in ${MENU['${key}']}    //li[descendant::p[text()="${key}"]]
        END    
Navigate
    [Arguments]    ${sub_menu}
    ${submenu_loc}    Set Variable    //a[descendant::p[text()="${sub_menu}"]]
    ${status}    Run Keyword And Return Status    Element Should Be Visible   ${submenu_loc}
    IF    not ${status}
        ${parent_menu}    Get Parent    ${sub_menu}
        Click Element    ${parent_menu}
        Wait Until Element Is Visible    ${submenu_loc}
    END
    Click Element    ${submenu_loc}
    Wait Until Element Is Visible    //h6[//span[text()="${sub_menu}"]]
    Run Keyword If    "${sub_menu}"=="Customers"
    ...    Sleep    2s