*-----------------------------------------------------------
* Title      : Draws The Shifted Tiles
* Written by : Madison Hamilton
* Date       : 2/15/25
* Description: This file draws the updated tile placement based on the user input.
*-----------------------------------------------------------
DrawShiftedTiles:
    lea     GameGrid, a0          ; Load game grid
    lea     GameGridPos, a1       ; Load tile position array
    moveq   #15, d7               ; Loop through all 16 tiles
RedrawLoop:
    move.w  (a0),d0               ; Get tile value from GameGrid
    cmp.w   #0,d0                 ; If empty, skip drawing
    beq     SkipDraw   
    move.l  (a1),a2  
    cmp.l   #0,a2
    beq     SkipDraw 
    cmp.w   #2,d0
    beq     SetColorTwo
    cmp.w   #4,d0
    beq     SetColorFour
    cmp.w   #8,d0
    beq     SetColorEight
    cmp.w   #16,d0
    beq     SetColorSixteen
    cmp.w   #32,d0
    beq     SetColorThirtyTwo
    cmp.w   #64,d0
    beq     SetColorSixtyFour
    cmp.w   #128,d0
    beq     SetColorOneTwentyEight
    cmp.w   #256,d0
    beq     SetColorTwoFiftySix
    cmp.w   #512,d0
    beq     SetColorFiveTwelve
    cmp.w   #1024,d0
    beq     SetColorTenTwentyFour
    cmp.w   #2048,d0
    beq     SetColorTwentyFourtyEight
    
    bra     SkipDraw                    ; Should never hit this
       
SetColorTwo:
    move.l  #TAN,d6
    bra     ApplyTileColor
SetColorFour:
    move.l  #Tile4_COLOR,d6
    bra     ApplyTileColor  
SetColorEight:
    move.l  #Tile8_COLOR,d6
    bra     ApplyTileColor
SetColorSixteen:
    move.l  #Tile16_COLOR,d6
    bra     ApplyTileColor
SetColorThirtyTwo:
    move.l  #Tile32_COLOR,d6
    bra     ApplyTileColor
SetColorSixtyFour:
    move.l  #Tile64_COLOR,d6
    bra     ApplyTileColor
SetColorOneTwentyEight:
    move.l  #Tile128_COLOR,d6
    bra     ApplyTileColor
SetColorTwoFiftySix:
    move.l  #Tile256_COLOR,d6
    bra     ApplyTileColor
SetColorFiveTwelve:
    move.l  #Tile512_COLOR,d6
    bra     ApplyTileColor
SetColorTenTwentyFour:
    move.l  #Tile1024_COLOR,d6
    bra     ApplyTileColor
SetColorTwentyFourtyEight:
    move.l  #Tile2048_COLOR,d6
    
ApplyTileColor:
    move.l  d6,d1
    move.b  #PEN_COLOR,d0
    trap    #15
    move.b  #SET_FILL_COLOR,d0
    trap    #15
         
    move.w  (a2),d1               ; Left X
    move.w  2(a2),d2              ; Upper Y
    move.w  4(a2),d3              ; Right X
    move.w  6(a2),d4              ; Lower Y  
    move.b  #DRAW_RECT, d0
    trap    #15                   ; Draw the tile
SkipDraw:
    addq.l  #2,a0                 ; Move to the next tile value
    addq.l  #4,a1
    dbra    d7,RedrawLoop         ; Repeat for all tiles
    rts





*~Font name~Courier New~
*~Font size~13~
*~Tab type~1~
*~Tab size~4~
