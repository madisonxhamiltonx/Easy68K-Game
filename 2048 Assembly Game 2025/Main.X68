*-----------------------------------------------------------
* Title      : Main 
* Written by : Madison Hamilton
* Date       : 01/29/2025
* Description: Runs the game (badly)
*-----------------------------------------------------------
    ORG    $1000
START:
    jsr         SetUp                          
    jsr         ShowLoadingScreen              ; Shows the game loading screen
    jsr         SetUpTitleScreen                ; Loads in the Logo/Instructions
    jsr         PlayTitleSound                  ; Plays A BOOM when the title loads in
WaitForInput:
    move.b      #READ_CHAR_FROM_KEYBOARD,d0
    trap        #15
    move.b      #'S',d2
    cmp.b       d1,d2
    bne         WaitForInput
Screen:   
    jsr         DrawGameField            ; Loads the 4x4 grid  
    jsr         SpawnTwoTiles
    move.b      #DISPLAY_SCREEN,d0
    trap        #15
GameLoop:
    jsr         PressKeys
       
    jsr         CheckMove
    tst.b       d0
    beq         GameLoop                   ; If no movement go back to waiting.
   
    jsr         PlayTileMoveNoise          ; Plays Tile movement noise
    jsr         DrawShiftedTiles           ; If movement occurred, update visuals
    jsr         ClearOldTiles              ; Clears Previous tiles
    jsr         PrintTileNumbers           ; Gets number inside of tile     
    jsr         NewTileSpawn               ; Spawns a new 2 or 4 tile in a random pos 
        
CheckIfWinGame: 
    jsr         CheckWin
    tst.b       d0
    beq         CheckIfGameOver
    jsr         InitWinningSound
    jsr         WinningScreen
    jsr         PlayWinningNoise
    jsr         PlayAgain       
CheckIfGameOver:       
    jsr         CheckGameOver
    tst.b       d0
    beq         GameLoop
    JSR         InitLosingSound
    jsr         GameOverScreen
    jsr         PlayLosingNoise
PlayAgain:
    move.b      #READ_CHAR_FROM_KEYBOARD,d0
    trap        #15
    move.b      #'P',d2
    cmp.b       d1,d2
    bne         EndRestart
    jsr         ClearGameGrid
    jsr         Screen
EndRestart:    
    jsr         EndGame
EndGame:  
    SIMHALT             ; halt simulator 




  
* Put variables and constants here 
      include   'SetUp.X68'    
      include   'Loading Screen.X68'
      include   'TitleScreen.X68'
      
      
      include   'Equates.X68' 
      include   'GameFieldDraw.X68'
      include   'Tables.X68'  
      include   'SpawnInitialTiles.X68'
      include   'SpawnTiles.X68' 
      include   'RandomNumbers.X68'
      include   'TileMovement.X68'
      include   'DrawShiftedTiles.X68'
      include   'ClearOldTiles.X68'
      include   'GetNumberInTile.X68'
      include   'StorePreviousGrid.X68'
      include   'CheckMove.X68'
      include   'Audio.X68'
      include   'MergingTiles.X68'
      include   'ClearGameGrid.X68'
      include    'MoveTilesAgain.X68'
      include   'CheckGridFull.X68'
      include   'GameOverScreen.X68'
      include   'WinningScreen.X68'
      include   'WinConditions.X68'
      include   'UpdateMoves.X68'
         
  
    END    START        ; last line of source

 



















































*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
