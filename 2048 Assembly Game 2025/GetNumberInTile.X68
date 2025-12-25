*-----------------------------------------------------------
* Title      : GetTileNumberInTile
* Written by : Madison Hamilton
* Date       : 01/26/25
* Description: Thsi file prints the number inside the updated tile.
*-----------------------------------------------------------
PrintTileNumbers:
    lea     GameGrid, a0          ; Load game grid
    lea     GameGridPos,a3        ; Load tile position array
    moveq   #15,d7                ; Loop through all 16 tiles
PrintLoop:
    move.w  (a0),d0               ; Get tile value from GameGrid
    cmp.w   #0,d0                 ; If empty, skip printing
    beq     SkipNumber  
    move.l  (a3),a2               ; Get tile position from GameGridPos
    cmp.l   #0,a2                 ; Check if valid position
    beq     SkipNumber

    ; Compute Text Position (Center of Tile)
    move.w  (a2),d1               ; Left X
    move.w  4(a2),d3              ; Right X
    add.w   d1,d3                 ; Left X + Right X
    lsr.w   #1,d3                 ; Divide by 2 = Center X

    move.w  2(a2),d2              ; Upper Y
    move.w  6(a2),d4              ; Lower Y
    add.w   d2,d4                 ; Upper Y + Lower Y
    lsr.w   #1,d4                 ; Divide by 2 = Center Y

    ; **Choose Text Based on Tile Value**
    cmp.w   #2, d0
    beq     DisplayTwoTileText
    cmp.w   #4, d0
    beq     DisplayFourTileText
    cmp.w   #8, d0
    beq     DisplayEightTileText
    cmp.w   #16, d0
    beq     DisplaySixteenTileText
    cmp.w   #32, d0
    beq     DisplayThirtyTwoTileText
    cmp.w   #64, d0
    beq     DisplaySixtyFourTileText
    cmp.w   #128, d0
    beq     DisplayOneTwentyEightTileText
    cmp.w   #256, d0
    beq     DisplayTwoFiftySixTileText
    cmp.w   #512, d0
    beq     DisplayFiveTwelveTileText
    cmp.w   #1024, d0
    beq     DisplayTenTwentyFourTileText
    cmp.w   #2048, d0
    beq     DisplayTwentyFourtyEightTileText 
    bra     SkipNumber

DisplayTwoTileText:
    lea     Two_Text,a1
    bra     DisplayTileTwoText
DisplayFourTileText:
    lea     Four_Text,a1
    bra     DisplayTileFourText   
DisplayEightTileText:
    lea     Eight_Text,a1
    bra     DisplayTileEightText
DisplaySixteenTileText:
    lea     Sixteen_Text,a1
    bra     DisplayTileSixteenText
DisplayThirtyTwoTileText:
    lea     ThirtyTwo_Text,a1
    bra     DisplayTileThirtyTwoText 
DisplaySixtyFourTileText:
    lea     SixtyFour_Text,a1
    bra     DisplayTileSixtyFourText  
DisplayOneTwentyEightTileText:
    lea     OneTwentyEight_Text,a1
    bra     DisplayTileOneTwentyEightText
DisplayTwoFiftySixTileText:
    lea     TwoFiftySix_Text,a1
    bra     DisplayTileTwoFiftySixText   
DisplayFiveTwelveTileText:
    lea     FiveTwelve_Text,a1
    bra     DisplayTileFiveTwelveText    
DisplayTenTwentyFourTileText:
    lea     OneZeroTwoFour_Text,a1
    bra     DisplayTileOneZeroTwoFourText
DisplayTwentyFourtyEightTileText:
    lea     TwoZeroFourEight_Text,a1
    bra     DisplayTileTwentyFourtyEightText

DisplayTileTwoText:
    MOVE.L      #TAN,D1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #TAN,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #FONT_SIZE_TILES,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15
 
    sub.w       #20,d3
    sub.w       #25,d4
    
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber
DisplayTileFourText:
    MOVE.L      #Tile4_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR, d0
    trap        #15
    move.l      #Tile4_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK, d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #FONT_SIZE_TILES,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15
    sub.w       #20,d3
    sub.w       #25,d4
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber 
DisplayTileEightText
    move.l      #Tile8_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile8_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #FONT_SIZE_TILES,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15  
    sub.w       #20,d3
    sub.w       #25,d4   
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber   
DisplayTileSixteenText:
    move.l      #Tile16_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile16_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #FONT_SIZE_TILES,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15   
    sub.w       #35,d3
    sub.w       #25,d4  
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber
DisplayTileThirtyTwoText:
    move.l      #Tile32_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile32_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #FONT_SIZE_TILES,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15   
    sub.w       #35,d3
    sub.w       #25,d4  
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber  

DisplayTileSixtyFourText:
    move.l      #Tile64_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile64_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #FONT_SIZE_TILES,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15   
    sub.w       #35,d3
    sub.w       #25,d4  
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber  

DisplayTileOneTwentyEightText:
    move.l      #Tile128_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile128_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #THREE_DIGIT_FONT_SIZE,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15   
    sub.w       #45,d3
    sub.w       #25,d4  
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber  

DisplayTileTwoFiftySixText:
    move.l      #Tile256_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile256_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #THREE_DIGIT_FONT_SIZE,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15   
    sub.w       #45,d3
    sub.w       #25,d4  
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber  


DisplayTileFiveTwelveText:
    move.l      #Tile512_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile512_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #THREE_DIGIT_FONT_SIZE,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15   
    sub.w       #45,d3
    sub.w       #25,d4  
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber  


DisplayTileOneZeroTwoFourText:
    move.l      #Tile1024_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile1024_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #FOUR_DIGIT_FONT_SIZE,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15   
    sub.w       #55,d3
    sub.w       #25,d4  
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber  
DisplayTileTwentyFourtyEightText:
    move.l      #Tile2048_COLOR,d1                         ; Outline Color
    move.b      #PEN_COLOR,d0
    trap        #15
    move.l      #Tile2048_COLOR,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES,d0        ; Trap to set the text font properties
    move.l      #BLACK,d1                      ; Set font color to black
    move.b      #FONT_TERMINAL,d2              ; Type of font
    lsl.w       #8,d2                          ; Shift left to set font size
    move.b      #FOUR_DIGIT_FONT_SIZE,d2            ; Font size
    swap        d2
    move.w      #BOLD_FONT_STYLE,d2            ; Bolded 
    trap        #15   
    sub.w       #55,d3
    sub.w       #25,d4  
    move.l      #DRAW_STRING,d0
    move.w      d3,d1                 ; Center X
    move.w      d4,d2                 ; Center Y
    trap        #15                     ; Draw the number
    bra         SkipNumber 

SkipNumber:
    addq.l      #2,a0                      ; Move to next tile value
    addq.l      #4,a3                      ; Move to next tile position
    dbra        d7, PrintLoop               ; Repeat for all tiles
    move.b      #DISPLAY_SCREEN, d0         ; Refresh the screen
    trap        #15
    rts

















*~Font name~Courier New~
*~Font size~13~
*~Tab type~1~
*~Tab size~4~
