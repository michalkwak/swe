*** Settings ***
Resource  resource.robot
Suite Setup     Open And Configure Browser
Suite Teardown  Close Browser
Test Setup      Go To Main Page

*** Test Cases ***
Main Page Lists All Game Modes
    Main Page Should Be Open
    Get Text  body  *=  Player vs Player
    Get Text  body  *=  Player vs AI
    Get Text  body  *=  Player vs Smart AI

Starting A Game Shows Empty Scoreboard
    Start Game  Player vs AI
    Score Should Be  0  0  0
    No Result Should Be Shown
    History Should Have Rounds  0

Starting A New Game Resets The Score
    Start Game  Player vs AI
    Play Move  Scissors
    Score Should Be  1  0  0
    Start Game  Player vs AI
    Score Should Be  0  0  0

Header Link Returns To Main Page
    Start Game  Player vs AI
    Click  h1 >> a
    Main Page Should Be Open
