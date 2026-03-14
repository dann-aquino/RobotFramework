*** Settings ***
Library    SeleniumLibrary
Library    Collections

*** Variables ***


*** Test Cases ***
TEST-00001
    [Documentation]    Test Descriptions
    # Log     Hello World!
    ${var_1}  Set Variable    5
    ${var_2}  Set Variable    3

    ${sum}    Evaluate    ${var_1} + ${var_2}
    Log    ${sum}
    Log To Console   ${${var_1}+${var_2}}

    ${difference}    Evaluate    ${var_1} - ${var_2}
    Log    ${sum}
    Log To Console     ${${var_1}-${var_2}}

    ${product}    Evaluate    ${var_1} * ${var_2}
    Log    ${sum}
    Log To Console     ${${var_1}*${var_2}}

    ${quotient}    Evaluate    ${var_1}/${var_2}
    Log    ${sum}
    Log To Console     ${${var_1}/${var_2}}

TEST-00002
    [Documentation]    String Concatenation
    ${var_1}    Set Variable    16
    ${var_2}    Set Variable    8

    ${result}    Evaluate    "${var_1}" + " " + "${var_2}"
    ${result}    Set Variable    ${var_1} ${var_2}${var_1} #space to have space
    Log To Console    ${result}

TEST-00003
    [Documentation]    List Examples
    ${list_1}    Create List    value_1    value_2    value_3
    Log To Console    ${list_1}
    Append To List    ${list_1}    value_4

TEST-00004
    [Documentation]    Dictionary Examples
    ${dict_1}    Create Dictionary    key_1=value_1    key_2=value_2    key_3=value_3
    Log To Console    ${dict_1}
    Log To Console    ${dict_1['key_1']}
    Set To Dictionary    ${dict_1}    key_4=value_4
    Log To Console    ${dict_1}

TEST-00005
    [Documentation]    For Loop
    ${list_1}    Create List    value1    value2    value3
    FOR    ${element}    IN    @{list_1}
        Log To Console    ${element}
    END

    FOR    ${element}    IN    value1    value2    value3
        Log To Console    ${element}
    END

    FOR    ${i}    IN RANGE    0    10    #START END STEPS
        Log To Console    ${i}
    END

    ${len}    Get Length    ${list_1}
    FOR    ${i}    IN RANGE   0    ${len}
        Log To Console    ${list_1[${i}]}
    END

    FOR    ${index}    ${element}    IN ENUMERATE   @{list_1}
        Log To Console    ${index+1}. ${element}
    END  

    ${dict_1}    Create Dictionary    key_1=value_1    key_2=value_2    key_3=value_3
    FOR    ${key}    IN    @{dict_1.keys()}
        Log To Console    ${dict_1["${key}"]}
    END  

    FOR    ${i}    IN    1    2    3    #THIS OR IN RANGE 1 4
        FOR    ${j}    IN    A    B    C
            Log To Console    ${i}:${j}
        END  
    END

TEST-00006
    [Documentation]    Assertions
    ${ans}    Evaluate    1+1
    Should Be Equal As Integers    ${ans}    2
    Should Be Equal As Strings    ${ans}    2    #Only one is being read?

TEST-00007
    [Documentation]    IF STATEMENTS
    ${ans}    Evaluate    1+1
    IF    ${ans}!=3
        Fail    Failed
    END

TEST-00008
    [Documentation]    Browser
    Open Browser    https://www.google.com    chrome
    Sleep    5s

TEST-00009
    ${num}    Evaluate    random.randint(1,100)    random    
    ${remainder}    Evaluate    ${num}%2

    IF    ${remainder}==0
        Pass Execution    PASS:${num} is an even number.
    ELSE
        Fail    FAIL: ${num} is an odd number.
        
    END
        
*** Keywords ***
Log Console
    [Arguments]    ${text}    ${level}=INFO
    Log    ${text}
    Log To Console    \n${text}    level

