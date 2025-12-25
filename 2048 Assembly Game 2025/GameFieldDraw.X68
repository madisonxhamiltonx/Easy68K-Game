*-----------------------------------------------------------
* Title      : 2048+
* Written by : Madison Hamilton
* Date       : 01/29/25
* Description: Draws my 4x4 GameField grid and my score box
*-----------------------------------------------------------
BufferingDraw       ds.b    1
DrawGameField:
    move.b      #CLEAR_SCREEN, d0
    move.w      #CLEAR_SCREEN_CODE,d1
    trap        #15                                  ; Clearing screen
* Drawing grid
    move.l  #BLACK,d1                  ; Setting fill color to black
    move.b  #SET_FILL_COLOR, d0
    trap    #15 
* Set outline color to WHITE
    MOVE.L  #WHITE,D1
    move.b  #PEN_COLOR, d0
    trap    #15                        ; Grid color is white 
    move.b  #SET_PEN_WIDTH, d0
    move.b  #5, d1
    trap    #15                        ; Thickness of grid
* Center of screen 
    move.w  #Screen_Width, d0          ; Load screen width into d0
    lsr.w   #1, d0                     ; Divide by 2 to get horizontal center
    move.w  d0, d2                     ; Temporarily store horizontal center in d2
    move.w  #Screen_Height, d0         ; Load screen height into d0
    lsr.w   #1, d0                     ; Divide by 2 to get vertical center
    move.w  d0, d3                     ; Temporarily store vertical center in d3
* Calculate Top-Left Corner
    move.w  d2, d0                     ; Load horizontal center into d0
    sub.w   #260, d0                     ; Subtract half the rectangle's width 
    move.w  d0, d1                     ; Store Top-Left X (Left X)
    move.w  d3, d0                     ; Load vertical center into d0
    sub.w   #260, d0                   ; Subtract half the rectangle's height 
    move.w  d0, d2                     ; Store Top-Left Y (Upper Y)
* Calculate Bottom-Right Corner
    move.w  d1, d0                     ; Load Top-Left X into d0
    add.w   #520, d0                   ; Add rectangle width 
    move.w  d0, d3                     ; Store Bottom-Right X (Right X)
    move.w  d2, d0                     ; Load Top-Left Y into d0
    add.w   #520, d0                   ; Add rectangle height (10px)
    move.w  d0, d4                     ; Store Bottom-Right Y (Lower Y)
* Draw the rectangle
    move.b  #DRAW_RECT, d0             ; Trap code to draw rectangle
    trap    #15                        ; Execute trap
* Outer part of grid is done.
    move.b  #DRAW_LINE, d0
    move.w  #190, d1                   ; Start of line X
    move.w  #320, d2                   ; Start of line Y
    move.w  #710, d3                   ; End of line X
    move.w  #320, d4                   ; End of line Y
    trap    #15                        ; Draw line
    move.b  #DRAW_LINE, d0
    move.w  #190, d1                   ; Start of line X
    move.w  #450, d2                   ; Start of line Y
    move.w  #710, d3                   ; End of line X
    move.w  #450, d4                   ; End of line Y
    trap    #15                        ; Draw line
    move.b  #DRAW_LINE, d0
    move.w  #190, d1                   ; Start of line X
    move.w  #580, d2                   ; Start of line Y
    move.w  #710, d3                   ; End of line X
    move.w  #580, d4                   ; End of line Y
    trap    #15                        ; Draw line
* Horizontal lines of grid are finished^
    move.b  #DRAW_LINE, d0
    move.w  #320, d1                   ; Start of line X
    move.w  #190, d2                   ; Start of line Y
    move.w  #320, d3                   ; End of line X
    move.w  #710, d4                   ; End of line Y
    trap    #15                        ; Draw line
    move.b  #DRAW_LINE, d0
    move.w  #450, d1                   ; Start of line X
    move.w  #190, d2                   ; Start of line Y
    move.w  #450, d3                   ; End of line X
    move.w  #710, d4                   ; End of line Y nc
    trap    #15
    move.b  #DRAW_LINE, d0
    move.w  #575, d1                   ; Start of line X
    move.w  #190, d2                   ; Start of line Y
    move.w  #575, d3                   ; End of line X
    move.w  #710, d4                   ; End of line Y nc
    trap    #15  
* Vertical lines of grid are finished.^
*
** Making score box 
*    move.b  #SET_PEN_WIDTH, d0
*    move.b  #3, d1
*    trap    #15 
*    move.w  #500, d1                        ; Left X (10)gd
*    move.w  #80, d2                         ; Upper Y (10)
*    move.w  #650, d3                        ; Right X 
*    move.w  #145, d4                        ; Lower Y 
*    move.b  #DRAW_RECT, d0                  ; Task code for drawing rectangle
*    trap    #15                             ; Draw the rectangle

** Write score on top of the score box
*    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
*    move.l  #WHITE, d1                      ; Color of font.
*    move.b  #FONT_TERMINAL, d2              ; Type of font
*    lsl.w   #8, d2
*    move.b  #FONT_SIZE, d2                  ; Font size of 18
*    swap    d2
*    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
*    trap    #15
*    move.w  #490,d1                         ; X coord on string
*    move.w  #35, d2                         ; Y coord of string 
*    move.l  #DRAW_STRING,d0                 ; The system call to output a string
*    lea     Score_Text,a1                   ; Loading the address of the string
*    trap    #15 
*
** Write moves below  the grid
*    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
*    move.l  #WHITE, d1                      ; Color of font.
*    move.b  #FONT_TERMINAL, d2              ; Type of font
*    lsl.w   #8, d2
*    move.b  #25, d2                  ; Font size of 18
*    swap    d2
*    move.w  #NO_FONT_STYLE, d2              ; Not bolded or underlined so theres no font style
*    trap    #15
*    move.w  #185,d1                         ; X coord on string
*    move.w  #715, d2                         ; Y coord of string 
*    move.l  #DRAW_STRING,d0                 ; The system call to output a string
*    lea     Moves_Text,a1                   ; Loading the address of the string
*    trap    #15 
    move.b  #DISPLAY_SCREEN, d0
    trap    #15
    rts

* Put variables and constants here
Screen_Width            EQU 900
Screen_Height           EQU 900
Moves_Text              dc.b    'Press (U) to undo previous move',0
Score_Text              dc.b    ' Score',0
TileBuffer1             ds.l    1 





*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
