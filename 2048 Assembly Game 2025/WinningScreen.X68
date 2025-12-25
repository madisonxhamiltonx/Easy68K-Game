*-----------------------------------------------------------
* Title      :  Win Screen
* Written by :  Madison Hamilton
* Date       :  02/17/25
* Description:  This screen displays if the user wins the game
*-----------------------------------------------------------
WinningScreen:             ; first instruction of program   
* This parts shows a winning over screen when the player reaches the 2048 block
    move.b      #CLEAR_SCREEN, d0
    move.w      #CLEAR_SCREEN_CODE,d1
    trap        #15    
    move.l      #BLACK,d1                         ; Block Color
    move.b      #SET_FILL_COLOR,d0
    trap        #15
    move.b      #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l      #Tile4_COLOR,d1               ; Color of font.
    move.b      #FONT_TERMINAL,d2               ; Type of font
    lsl.w       #8, d2
    move.b      #70, d2                  
    swap        d2
    move.w      #BOLD_FONT_STYLE, d2            ; Not bolded or underlined so theres no font style
    trap        #15
    
    
    move.w  #20,d1                          ; X coord on string
    move.w  #290, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     CongratsMsg,a1                  ; Loading the address of the string
    trap    #15
* This part prints a you won message
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #Tile8, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #50, d2                  
    swap    d2
    move.w  #BOLD_FONT_STYLE, d2            ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #10,d1                          ; X coord on string
    move.w  #440, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     YouWon,a1                       ; Loading the address of the string
    trap    #15
**_________________________________________________________________________________________________
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #Tile2048, d1                   ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #30, d2                  
    swap    d2
    move.w  #BOLD_FONT_STYLE, d2            ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #150,d1                         ; X coord on string
    move.w  #560, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     SnarkyMsg,a1                    ; Loading the address of the string
    trap    #15
*________________________________________________________________________________________________
   
* This prompts the user to press (P) to play again restarting the simulator  
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #Tile32, d1                     ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #35, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #140,d1                         ; X coord on string
    move.w  #650, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     RestartMsgWin,a1                   ; Loading the address of the string
    trap    #15
* This prompts the user to press (esc) to end the game.  
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #Tile128, d1                        ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #35, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #130,d1                         ; X coord on string
    move.w  #750, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     ExitGameMsgWin,a1                  ; Loading the address of the string
    trap    #15
   move.b  #DISPLAY_SCREEN,d0              ; Displays the screen
    trap    #15 
    rts       





   
FONT_TERMINAL               EQU     2
FONT_SIZE                   EQU     30
NO_FONT_STYLE               EQU     0
DRAW_STRING                 EQU     95      ;certain x,y coord
CongratsMsg      dc.l    '   Congratulations',0
YouWon           dc.l    '  You beat the game!',0
RestartMsgWin       dc.l    'Press (P) to play again',0
ExitGameMsgWin      dc.l    'Press (esc) to exit game',0
SnarkyMsg        dc.l    'But can you do it twice?',0

Tile16                      EQU     $0047A9FF ;(tile 16)     
Tile32                      EQU     $006060EE ;(tile 32)
Tile128                     EQU     $0046FCFF ;(tile 128)
Tile256_COLOR               EQU     $00A3FAFF ;(tile 256)
Tile2048                    EQU     $00A3B6FF ;(tile2048










*~Font name~Courier New~
*~Font size~15~
*~Tab type~1~
*~Tab size~4~
