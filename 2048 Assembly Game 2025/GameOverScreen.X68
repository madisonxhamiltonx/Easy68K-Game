*-----------------------------------------------------------
* Title      : End of Game Screen
* Written by : Madison Hamilton
* Date       : 2/5/2025
* Description: This file displays the end of game screen.
               *Displays the game over visual.
               *Promps the user to press (P) or (esc) to play again or exit the game.
*-----------------------------------------------------------
* This parts shows a Game over screen when the player has no more valid moves left.
GameOverScreen:
    move.b      #CLEAR_SCREEN, d0
    move.w      #CLEAR_SCREEN_CODE,d1
    trap        #15    
    move.l      #BLACK,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15

    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #Tile256, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #80, d2                  
    swap    d2
    move.w  #BOLD_FONT_STYLE, d2            ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #110,d1                         ; X coord on string
    move.w  #360, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     GameOverMsg,a1                  ; Loading the address of the string
    trap    #15
    
    
    
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #Tile128, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #40, d2                  
    swap    d2
    move.w  #BOLD_FONT_STYLE, d2            ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #190,d1                         ; X coord on string
    move.w  #490, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     HighScoreMsg,a1                  ; Loading the address of the string
    trap    #15

*________________________________________________________________________________________________
   
* This prompts the user to press (P) to play again restarting the simulator  
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #Tile32, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #35, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #140,d1                         ; X coord on string
    move.w  #650, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     RestartMsg,a1                   ; Loading the address of the string
    trap    #15


    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #Tile128, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #35, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #140,d1                         ; X coord on string
    move.w  #730, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     EndGameMsg,a1                   ; Loading the address of the string
    trap    #15
    move.b  #DISPLAY_SCREEN,D0
    trap    #15  
    rts
    
* Put variables and constants here
BOLD_FONT_STYLE             EQU     1
SET_SCREEN_SIZE             EQU     33
Screen_Width                EQU     900
Screen_Height               EQU     900
SET_FONT_PROPERTIES         EQU     21
WHITE                       EQU     $00FFFFFF 
RED                         EQU     $000000FF
FONT_TERMINAL               EQU     2
FONT_SIZE                   EQU     30
NO_FONT_STYLE               EQU     0
DRAW_STRING                 EQU     95      ;certain x,y coord
DISPLAY_SCREEN              EQU     94

GameOverMsg      dc.l    ' Game Over',0
HighScoreMsg     dc.l    '   You Lost :(',0
RestartMsg       dc.l    'Press (P) to play again',0
EndGameMsg       dc.l    ' Press (E) to end game',0
Tile16                      EQU     $0047A9FF ;(tile 16)     
Tile32                      EQU     $006060EE ;(tile 32)
Tile128                     EQU     $0046FCFF ;(tile 128)
Tile256                     EQU     $00A3FAFF ;(tile 256)










*~Font name~Courier New~
*~Font size~15~
*~Tab type~1~
*~Tab size~4~
