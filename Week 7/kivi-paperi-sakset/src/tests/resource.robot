*** Settings ***
Library  Browser

*** Variables ***
${SERVER}    localhost:5001
${DELAY}     500ms
${HOME_URL}  http://${SERVER}
${GAME_URL}  http://${SERVER}/peli
${BROWSER}   chromium
${HEADLESS}  false

*** Keywords ***
Open And Configure Browser
    IF  $HEADLESS == 'true'
        New Browser  browser=${BROWSER}  headless=True
    ELSE
        New Browser  browser=${BROWSER}  headless=False  slowMo=${DELAY}
    END
    New Context
    New Page  about:blank

Go To Main Page
    Go To  ${HOME_URL}

Main Page Should Be Open
    Get Text  body  *=  Choose your opponent

Start Game
    [Arguments]  ${mode}
    Go To Main Page
    Click  text="${mode}"
    Get Text  body  *=  ${mode}

Play Move
    [Arguments]  ${move}
    Click  button[name="siirto"] >> text=${move}

Play Moves
    [Arguments]  @{moves}
    FOR  ${move}  IN  @{moves}
        Play Move  ${move}
    END

End Game
    Click  text=End game

Score Should Be
    [Arguments]  ${first}  ${draws}  ${second}
    Get Text  id=pisteet-1  ==  ${first}
    Get Text  id=tasapelit  ==  ${draws}
    Get Text  id=pisteet-2  ==  ${second}

Result Should Be
    [Arguments]  ${text}
    Get Text  id=tulos  *=  ${text}

No Result Should Be Shown
    Get Element Count  id=tulos  ==  0

Turn Text Should Contain
    [Arguments]  ${text}
    Get Text  id=vuoro  *=  ${text}

History Should Have Rounds
    [Arguments]  ${count}
    Get Element Count  .historia li  ==  ${count}
