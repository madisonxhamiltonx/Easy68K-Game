*-----------------------------------------------------------
* Title      : Random Tile Spawns on Board
* Written by : Madison Hamilton
* Date       : 2/05/24
* Description: 
*-----------------------------------------------------------    
NewTileSpawn:
     
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #BLACK, d1                      ; Set font color to black
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2                          ; Shift left to set font size
    move.b  #FONT_SIZE_TILES, d2            ; Font size
    swap    d2
    move.w  #BOLD_FONT_STYLE, d2            ; Bolded 
    trap    #15            
FindEmpty:
    jsr      getRandomByteIntod6            ; Gets random value into d6 
    andi.l   #15,d6                         ; Gets value 0-15 (valid tile pos)
    move.l   d6,d1                          ; Stores value in d1
    lea     GameGrid,a0                     ; Load base address for GameGrid
    lsl.w   #1,d1                           ; Multiply index by 2 (uses words)
    add.w   d1,a0                           ; Move to correct tile index
    cmp.w   #0,(a0)                         ; Check if tile is empty
    bne     FindEmpty                       ; If tile is occupied, pick another
    
    
    jsr      getRandomByteIntod6           ; Gets random value into d6 
    andi.l  #10,d6                         ; Gets value 0-15 (valid tile pos)
    cmp.b   #3,d6                          ;50% CHANCE AS OF NOW
    ble     SpawnTwoTile                   ; If in lower half of range spawn a '2' tile.      
SpawnFourTile:
    move.w  #4,(a0)                        ; Set tile value to 4 in GameGrid
    lea     GameGridPos,a1                
    mulu.w  #2,d1                          ; Multiply index by 2 (each is a word)
    
    move.l  (a1,d1),a2                     ; Load tiles position from GameGridPos
    
    move.l  #Tile4_COLOR,d1                ; Outline Color
    move.b  #PEN_COLOR, d0
    trap    #15
    move.l  #Tile4_COLOR,d1                   ; Block Color
    move.b  #SET_FILL_COLOR,D0
    trap    #15
    
    bra     DrawNewRandoTile                ; Drawing 
SpawnTwoTile:
    move.w  #2,(a0)                         ; Storing '2' in GameField 
    lea     GameGridPos,a1                  
    mulu.w  #2,d1                           ; Multiply index by 2 (each is a word)
    move.l  (a1,d1),a2                     ; Loading address of tile pos into a1    
    move.l  #TAN,D1                         ; Outline Color
    move.b  #PEN_COLOR, d0
    trap    #15
    move.l  #TAN,d1                         ; Block Color
    move.b  #SET_FILL_COLOR, d0
    trap    #15 
DrawNewRandoTile:   
   move.w   (a2),d1                  ; LEFT X
   move.w   2(a2),d2                 ; UPPER Y
   move.w   4(a2),d3                 ; RIGHT X
   move.w   6(a2),d4                 ; LOWER Y
   move.b   #DRAW_RECT,d0
   trap     #15     
Text:
   cmp.w    #2,(a0)                 ; Check if the tile is '2'
   bne      DisplayFourText         ; If not it must be '4'
DisplayTwoText:
   lea     TwoText,a1           
   bra     DisplayText  
DisplayFourText:
   lea     FourText,a1
DisplayText:
   add.w    d1,d3                   ; (Left X + Right X)
   lsr.w    #1,d3                   ; Divide by 2 = Center X
   add.w    d2,d4                   ; Upper Y + Lower Y) 
   lsr.w    #1,d4                   ; Divide by 2 = Center Y
*HERE: Prob gonna have to change   
   sub.w    #20,d3
   sub.w    #20,d4
   move.l   #DRAW_STRING,d0
   move.w   d3,d1                   ;Center X is in d3
   move.w   d4,d2                   ;Center y is in d4
   trap     #15
   move.b   #DISPLAY_SCREEN,d0
   trap     #15
   rts
   
TwoText     dc.b    '2',0
FourText     dc.b   '4',0





*~Font name~Courier New~
*~Font size~14~
*~Tab type~1~
*~Tab size~4~
