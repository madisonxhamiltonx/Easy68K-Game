*-----------------------------------------------------------
* Title      : Update Moves
* Written by : Madison Hamilton
* Date       : 03/02/25
* Description: Updates num of moves after user presses arrow key
*-----------------------------------------------------------
UpdateMoves:
    lea     Moves,a0            ; Load address of score variable
    move.w  (a0),d0             ; Load current score
    add.w   #1,d0               ; Increase score by 1
    move.w  d0,(a0)             ; Store updated score
    RTS
DisplayMoves:
    jsr     ClearText
    lea     Moves,a0
    move.w  (a0),d0
    lea     TextBuffer,a1
    jsr     ConvertNumberToString
    
    move.b  DRAW_STRING,D0
    move.l  #TextPos,d1
    lea     TextBuffer,a1
    trap    #15
    rts
    
    
ClearText:
    move.b  #CLEAR_SCREEN, d0
    move.w  #CLEAR_SCREEN_CODE,d1
    trap    #15
    rts
    
    
ConvertNumberToString:  
    lea    TextBuffer,a1
    moveq   #10,d2
    move.w  #0,d3 
   
ConvertLoop:
    divu    d2,d0
    swap    d0
    
    add.b   #'0',d0
    
    move.b  d0,(a1,d3)
    add.w   #1,d3
    swap    d0
    tst.w   d0
    bne     ConvertLoop
    
    move.b  #0,(a1,d3)
    rts
 




Moves           ds.w    1         ; Stores move count
TextBuffer      ds.b    6
TextPos         equ     $01000020




*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
