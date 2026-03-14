*** Settings ***
Resource    App.resource
Variables    ../Variables/customers.py

*** Keywords ***

Open Create Modal
    Click Element    //a[text()="Create"]
    Wait Until Element Is Visible    //h6[descendant::span[text()="Create Customer"]]

Clear Then Input Text
    [Arguments]    ${locator}    ${value}
    Press Keys    ${locator}    CTRL+a    BACKSPACE
    Input Text    ${locator}    ${value}

Clean Text
    [Arguments]    ${text}
    IF    "\\n" in """${text}"""
        ${text}    Evaluate    """${text}""".replace("\\n","")[1:]  
    END
    Return From Keyword    ${text}

Format Birthhday
    [Arguments]    ${date}
    ${formatted}    Evaluate    "/".join("${date}".split("-")[1:]+["${date}".split("-")[0]])
    RETURN    ${formatted}
Get Customer Row
    [Arguments]    ${user} 
    Navigate    Customers
    ${w}    Get WebElements    //tbody//tr
    FOR    ${i}    ${elem}    IN ENUMERATE    @{w}
        ${name}    Get Text    (//tbody//tr)[${i+1}]//td[2]
        ${name}    Clean Text    ${name}
        Return From Keyword If    "${user['first_name']} ${user['last_name']}"=="${name}"    ${i+1}
    END
    RETURN    None


Add A Customer
    [Arguments]    ${user}
    Navigate    Customers
    Open Create Modal
    Input Text    ${cust_txt_firstname}    ${user['first_name']}
    Input Text    ${cust_txt_lastname}    ${user['last_name']}
    Input Text    ${cust_txt_email}    ${user['email']}
    Input Text    ${cust_txt_birthday}    ${user['birthday']}
    Input Text    ${cust_txt_address}    ${user['address']['street']} ${user['address']['suite']}
    Input Text    ${cust_txt_city}    ${user['address']['city']}
    Input Text    ${cust_txt_stateAbbr}    ${user['address']['stateAbbr']}
    Input Text    ${cust_txt_zipcode}    ${user['address']['zipcode']}
    Input Text    ${cust_txt_password}    ${user['password']}
    Input Text    ${cust_txt_confirm_password}    ${user['password']} 
    Click Button    ${cust_btn_save}
    Wait Until Element Is Visible    ${cust_lbl_save}

Add Customers
    [Arguments]    ${count}    ${users}
    FOR    ${i}    IN RANGE    ${count}
        Add A Customer    ${users}[${i}]
    END

Update Customer
    [Arguments]    ${user}    ${user_row}
    Navigate    Customers
    Click Element    (//tbody//tr)[${user_row+1}]//td[2]
    Wait Until Element Is Visible    //h6[normalize-space()='Identity']
    Clear Then Input Text    ${cust_txt_firstname}    ${user['first_name']}
    Clear Then Input Text    ${cust_txt_lastname}    ${user['last_name']}
    Clear Then Input Text    ${cust_txt_email}    ${user['email']}
    Input Text    ${cust_txt_birthday}    ${user['birthday']}
    Clear Then Input Text    ${cust_txt_address}    ${user['address']['street']} ${user['address']['suite']}
    Clear Then Input Text    ${cust_txt_city}    ${user['address']['city']}
    Clear Then Input Text    ${cust_txt_stateAbbr}    ${user['address']['stateAbbr']}
    Clear Then Input Text    ${cust_txt_zipcode}    ${user['address']['zipcode']}
    Clear Then Input Text    ${cust_txt_password}    ${user['password']}
    Clear Then Input Text    ${cust_txt_confirm_password}    ${user['password']} 
    Click Button    ${cust_btn_save}

Update Customers
    [Arguments]    ${users}
    FOR    ${i}    IN RANGE    5    10
        Update Customer    ${users}[${i}]    ${i}
    END


Verify Customer Identity Details
    [Arguments]    ${user}
    Navigate    Customers
    ${user_row}    Get Customer Row    ${user}
    Wait Until Element Is Visible    (//tbody//tr)[${user_row}]//td[2]
    Click Element    (//tbody//tr)[${user_row}]//td[2]
    Wait Until Element Is Visible    ${cust_txt_firstname}

    ${locators}    Create List    ${cust_txt_firstname}    ${cust_txt_lastname}    ${cust_txt_email}    ${cust_txt_birthday}    ${cust_txt_address}    ${cust_txt_city}    ${cust_txt_stateAbbr}    ${cust_txt_zipcode}    ${cust_txt_password}    ${cust_txt_confirm_password}
    ${expected_values}    Create List    ${user['first_name']}    ${user['last_name']}    ${user['email']}    ${user['birthday']}    ${user['address']['street']} ${user['address']['suite']}      ${user['address']['city']}    ${user['address']['stateAbbr']}    ${user['address']['zipcode']}    ${user['password']}    ${user['password']} 

FOR     ${i}    ${locator}    IN ENUMERATE    @{locators}
        ${value_text}    Get Value    ${locator}
        
        IF    '${locator}'=='${cust_txt_birthday}'
            ${value_text}    Format Birthhday    ${value_text}

        END
        
        Should Be Equal As Strings    ${expected_values[${i}]}    ${value_text}
    END



Verify If Customer Is Added In The Table
    [Arguments]    ${user}
    ${user_row}    Get Customer Row    ${user}
    Should Not Be Equal As Strings    None    ${user_row}

Verify Customer Is Existing And Correct
    [Arguments]    ${user}
    Verify If Customer Is Added In The Table    ${user}
    Verify Customer Identity Details    ${user}

Verify Added Customers
    [Arguments]    ${count}    ${users}
    FOR    ${i}    IN RANGE    ${count}
        Verify Customer Is Existing And Correct    ${users}[${i}]
    END

Verify Updated Customers
    [Arguments]    ${users}
    FOR    ${i}    IN RANGE    5    10
        Verify Customer Is Existing And Correct    ${users}[${i}]
    END


Table Logs
    Navigate    Customers
    ${w}    Get WebElements    //tbody//tr
    
    FOR    ${i}    ${elem}    IN ENUMERATE    @{w}
        ${row_index}    Evaluate    ${i} + 1
        
        ${name}    Get Text    (//tbody//tr)[${row_index}]//td[2]
        ${name}    Clean Text    ${name}
        ${last_seen}    Get Text    (//tbody//tr)[${row_index}]//td[3]
        ${orders}    Get Text    (//tbody//tr)[${row_index}]//td[4]
        ${total_spent}    Get Text    (//tbody//tr)[${row_index}]//td[5]
        ${latest_purchase}    Get Text    (//tbody//tr)[${row_index}]//td[6]
        ${news}    Get Element Attribute    (//tbody//tr)[${row_index}]//td[7]//*[name()="svg"]   aria-label
        ${segments}    Get WebElements    (//tbody//tr)[${row_index}]//td[8]//div/div
        
        Log To Console    \n=====User ${row_index}=======
        Log To Console    Name: ${name}
        Log To Console    Last Seen: ${last_seen}
        Log To Console    Orders: ${orders}
        Log To Console    Total Spent: ${total_spent}
        Log To Console    News: ${news}


        IF    "${latest_purchase}" != ""
            Log To Console    Latest Purchase: ${latest_purchase}
        END

        ${segment_count}    Get Length    ${segments}
        
        IF    ${segment_count} 
            ${segment_string}    Set Variable    ${EMPTY}
            
            FOR    ${item}    IN    @{segments}
                ${text}    Get Text    ${item}
                
                IF    "${segment_string}" == ""
                    ${segment_string}    Set Variable    ${text}
                ELSE
                    ${segment_string}    Set Variable    ${segment_string}, ${text}
                END
            END
            
            Log To Console    Segments: ${segment_string}
        END
    END

Display And Calculate User Spending
    Navigate    Customers
    ${w}    Get WebElements    //tbody//tr
    
    ${total_spending}    Set Variable    0
    ${display_index}    Set Variable    1
    
    Log To Console    \n
    
    FOR    ${i}    ${elem}    IN ENUMERATE    @{w}
        ${row_index}    Evaluate    ${i} + 1
        
        ${name}    Get Text    (//tbody//tr)[${row_index}]//td[2]
        ${name}    Clean Text    ${name}
        ${total_spent_text}    Get Text    (//tbody//tr)[${row_index}]//td[5]

        ${spent_clean}    Evaluate    "${total_spent_text}".replace("$", "").replace(",", "").strip() or "0"
        ${spent_num}    Evaluate    float(${spent_clean})
        
        IF    ${spent_num} > 0
            Log To Console    ${display_index}. ${name} : ${total_spent_text}
            ${display_index}    Evaluate    ${display_index} + 1
        END

        ${total_spending}    Evaluate    ${total_spending} + ${spent_num}
    END
    

    ${formatted_total}    Evaluate    "{:,.2f}".format(${total_spending})
    Log To Console    ============
    Log To Console    Total Customer Spending: $${formatted_total}
    
    RETURN    ${total_spending}


Validate Total Spending
    [Arguments]    ${total_amount}
    ${formatted_amount}    Evaluate    "{:,.2f}".format(${total_amount})
    
    IF    ${total_amount} < 3500
        Fail    FAIL: Total Spending ($${formatted_amount}) is below minimum threshold ($3,500)
    ELSE
        Pass Execution    PASS: Total Spending ($${formatted_amount}) meets minimum threshold ($3,500)
    END