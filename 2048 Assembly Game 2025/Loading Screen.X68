*-----------------------------------------------------------
* Title      : Title 
* Written by : Madison Hamilton
* Date       : 01/29/2025
* Description: This file dispays the loading screen.             
*-----------------------------------------------------------
ShowLoadingScreen:   
** This parts shows a loading screen while my title screen loads in.
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #WHITE, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #40, d2                  
    swap    d2
    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
    trap    #15
*******************************************************       
    move.w  #120,d6                         ; X coord on string
    move.w  #0,d2                           ; Y coord of string
    move.w  #0,d3                           ; Falling speed   
FallLoop:
    move.b  #CLEAR_SCREEN, d0
    move.w  #CLEAR_SCREEN_CODE,d1
    trap    #15
    move.l  d6,d1
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     LoadingMsg,a1                   ; Loading the address of the string
    trap    #15  
    move.b  #DISPLAY_SCREEN,d0
    trap    #15        
    jsr     DelayFalling
    add.w   #1,d3 
    add.w   d3,d2 
    cmp.w   #700,d2   
    blt     FallLoop
    jsr     ClearReg
*************************************************************************
Period1Define:
    move.w  #740,d1                         ; X coord on string
    move.w  #0,d2                           ; Y coord of string
    move.w  #2,d3                           ; Falling speed
Period1FallLoop:
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     Period1,a1                      ; Loading the address of the string
    trap    #15  
    move.b  #DISPLAY_SCREEN,d0
    trap    #15
    jsr     DelayFalling
    add.w   #1,d3 
    add.w   d3,d2
    cmp.w   #670,d2  
    blt     Period1FallLoop
    jsr     ClearReg 
Period2Define:
    move.w  #785,d1                         ; X coord on string
    move.w  #0,d2                           ; Y coord of string
    move.w  #2,d3                           ; Falling speed   
Period2FallLoop: 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     Period2,a1                      ; Loading the address of the string
    trap    #15  
    move.b  #DISPLAY_SCREEN,d0
    trap    #15
    jsr     DelayFalling
    add.w   #1,d3
    add.w   d3,d2 
    cmp.w   #670,d2   
    blt     Period2FallLoop
    jsr     ClearReg
Period3Define:
    move.w  #825,d1                         ; X coord on string
    move.w  #0,d2                           ; Y coord of string
    move.w  #2,d3                           ; Falling speed   
Period3FallLoop: 
    move.l  #DRAW_STRING,d0                 ; The system call to output a string
    lea     Period3,a1                      ; Loading the address of the string
    trap    #15  
    move.b  #DISPLAY_SCREEN,d0
    trap    #15
    jsr     DelayFalling
    add.w   #1,d3
    add.w   d3,d2 
    cmp.w   #670,d2   
    blt     Period3FallLoop
    jsr     ClearReg
    jsr     ClrScrn   
    rts                         ;RETURNS TO MAIN FUNCTION
DelayFalling:
    move.l  #20000,d0
DelayLoop:
    subq.l  #1,d0
    bne     DelayLoop
    rts   
ClrScrn:
    move.b   #CLEAR_SCREEN, d0
    move.w  #CLEAR_SCREEN_CODE,d1
    trap    #15
    rts
ClearReg:    
    clr.l   d0
    clr.l   d1
    clr.l   d2
    clr.l   d3
    clr.l   d4
    clr.l   d5
    clr.l   d6
    clr.l   d7
    rts  
   
LoadingMsg      dc.l    'The Game is loading', 0
Period1         dc.l    '.', 0
Period2         dc.l    '.', 0
Period3         dc.l    '.', 0






















*~Font name~Courier New~
*~Font size~14~
*~Tab type~1~
*~Tab size~4~
