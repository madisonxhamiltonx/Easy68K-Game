*-----------------------------------------------------------
* Title      : Bitmap Chunk Subroutine
* Written by : Madison Hamilton
* Date       : 01/23/25
* Description: This is the file that draws the 2048 Logo bmp for the Start Screen.
*-----------------------------------------------------------  
EndianConversion:
* Converts endiness
    ror.w       #8, d0                      ; Rotate lower word to swap the bytes
    swap        d0                          ; Swap upper & lower words
    ror.w       #8, d0                      ; Rotate lower word again. 
    rts
SetUpTitleScreen:                         
    move.w      #0, StartX                  ; Set X coordinate to 0           
    move.w      #0, StartY                  ; Set Y coordinate to 0 
* Loading address of the bmp file into a0 
    lea         Image, a0
* Getting image height from from the header and convert endianess
    move.l      Offset_Height(a0),d3
    move.l      d3, d0
    move.l      d0, d3
    jsr         EndianConversion
    move.l      d0, d3
    subi.l      #1, d3
* Do the math for Initial Y
    clr.l       d2
    move.w      StartY, d2
    add.l       d3, d2
* Getting image Width from from the header and convert endianess
    move.l      Offset_Width(a0),d5
    move.l      d5, d0
    jsr         EndianConversion
    move.l      d0, d5
    subi.l      #1, d5
    move.w      d5, ImageWidth 
* Do the math for Initial X
    clr.l       d4
    move.w      StartX, d4 
* Gets the bpp from header & converts endianess
    clr.l       d6
    move.w      BITS_PER_PIXEL_OFFSET(a0),d6
    ror.w       #8, d6
* Starting address of pixel data 
    move.l      PIXEL_DATA_OFFSET(a0),d0
    jsr         EndianConversion
    add.l       d0, a0
DrawBMP:
* Set pen color for the 24bit
    move.l      #PEN_COLOR, d0
    clr.l       d1
    move.b      (a0)+, d1
    lsl.w       #8, d1
    move.b      (a0)+, d1
    lsl.l       #8, d1
    move.b      (a0)+, d1
    trap        #15
* Draw pixel at current location
    move.l      #DRAW_PIXEL, d0
    move.l      d4, d1
    trap        #15
* Update the X position and see if the row is finished
    addi.l      #1, d4
    dbra        d5, DrawBMP 
* Reset for next row
    clr.l       d5
    move.w      ImageWidth, d5
    sub.l       d5, d4
    subi.l      #1, d4
    subi.l      #1, d2
    dbra        d3, DrawBMP 
End:
* Displays Start Instruction
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #WHITE, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #FONT_SIZE, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #120,d1                         ; X coord on string
    move.w  #790, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     StartMsg,a1                     ; Loading the address of the string
    trap    #15
* Displays the "How to play" title.   
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #WHITE, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #40, d2                  
    swap    d2
    move.w  #4, d2                          ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #260,d1                         ; X coord on string
    move.w  #400, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     HowToPlayMsg ,a1                ; Loading the address of the string
    trap    #15 
* Displays How to play instructions
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #WHITE, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #28, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #100,d1                         ; X coord on string
    move.w  #475, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     Instructions1,a1                ; Loading the address of the string
    trap    #15
  
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #WHITE, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #28, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #85,d1                          ; X coord on string
    move.w  #523, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     Instructions2,a1                ; Loading the address of the string
    trap    #15
    
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #WHITE, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #40, d2                  
    swap    d2
    move.w  #4, d2                          ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #360,d1                         ; X coord on string
    move.w  #590, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     Instructions4,a1                   ; Loading the address of the string
    trap    #15 

    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #WHITE, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #28, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #85,d1                          ; X coord on string
    move.w  #665, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     Instructions5,a1                ; Loading the address of the string
    trap    #15

* Displays the "How to play" title.   
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #WHITE, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #28, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2                          ; Not bolded or underlined so theres no font style
    trap    #15
    move.w  #85,d1                         ; X coord on string
    move.w  #720, d2                        ; Y coord of string 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     FillUpMsg,a1                ; Loading the address of the string
    trap    #15






      
    move.b  #DISPLAY_SCREEN, d0             ; Loads the screen
    trap    #15
**********************************************************************
    rts

* Put variables and constants here
Offset_Width                    EQU     $12
Offset_Height                   EQU     $16
BITS_PER_PIXEL_OFFSET           EQU     $1C
PIXEL_DATA_OFFSET               EQU     $A
ScreenHeight                    dc.w    900
ScreenWidth                     dc.w    900
StartX                          ds.w    1 ; left edge
StartY                          ds.w    1 ; top edge
ImageWidth                      ds.l    1
ImageHeight                     ds.l    1
Image                           INCBIN  "FR2048LOGO.bmp"
StartMsg                        dc.l    'Press (S) to start the game!',0
HowToPlayMsg                    dc.l    'How to play:',0
FillUpMsg                       dc.l    '       Dont let the grid fill up!!',0
Instructions1                   dc.l    '  Use the arrow keys to move the tiles',0
Instructions2                   dc.l    '    Combine like blocks to "add" them',0
Instructions4                   dc.l    'Goal:',0
Instructions5                   dc.l    '        Make a 512 block to win',0































*~Font name~Courier New~
*~Font size~14~
*~Tab type~1~
*~Tab size~4~
