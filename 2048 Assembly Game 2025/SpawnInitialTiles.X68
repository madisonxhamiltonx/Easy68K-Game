*-----------------------------------------------------------
* Title      : Random Tile Spawns on Board
* Written by : Madison Hamilton
* Date       : 2/05/24
* Description: This file spawns 2 Random 2 tiles onto the board initially.
*-----------------------------------------------------------    
SpawnTwoTiles:
    move.w  #0,d7                    ; Counter for num of tiles
TextProp:
    MOVE.L  #TAN,D1
    move.b  #PEN_COLOR, d0
    trap    #15
    move.b  #SET_FONT_PROPERTIES, d0        ; Trap to set the text font properties
    move.l  #BLACK, d1                      ; Color of font.
    move.b  #FONT_TERMINAL, d2              ; Type of font
    lsl.w   #8, d2
    move.b  #FONT_SIZE_TILES, d2            ; Font size
    swap    d2
    move.w  #BOLD_FONT_STYLE, d2            ; Bolded 
    trap    #15
              
SpawnTile:
    jsr      getRandomByteIntod6     ; Gets random value into d6 
    andi.l   #15,d6                  ; AND an immediate value to make the value 0-15
    move.l   d6,d1                   ; Dont need to clr 
    lea     GameGrid,a0
    lsl.w   #1,d1
    add.w   d1,a0                    ; Move to correct tile index
    cmp.w   #0,(a0)                  ; If tile is occupied, pick another ******CHECK IF ANY ARE LEFT
    bne     SpawnTile                     
    move.w  #2,(a0)                  ; Tile is occupied with 2       
    lea     GameGridPos,a0
    mulu.w  #2,d1                     
    move.l  (a0,d1),a1               ; Loading address of tile pos into a1    
DrawTile:
   move.l   #TAN,d1                  ; Setting fill color to TAN
   move.b   #SET_FILL_COLOR, d0
   trap     #15                      ; Just the tile(Colors) 
     
   move.w   (a1),d1                  ; LEFT X
   move.w   2(a1),d2                 ; UPPER Y
   move.w   4(a1),d3                 ; RIGHT X
   move.w   6(a1),d4                 ; LOWER Y
 
   move.b   #DRAW_RECT,d0
   trap     #15     
Get2InTile:   
   add.w    d1,d3                   ; (Left X + Right X)
   lsr.w    #1,d3                   ; Divide by 2 = Center X
   add.w    d2,d4                   ; Upper Y + Lower Y) 
   lsr.w    #1,d4                   ; Divide by 2 = Center Y
*HERE: Prob gonna have to change   
   sub.w    #20,d3
   sub.w    #25,d4
   move.l   #DRAW_STRING,d0
   move.w   d3,d1                   ;Center X is in d3
   move.w   d4,d2                   ;Center y is in d4
   lea      Two_Text,a1
   trap     #15
  
   addq.w  #1,d7
   cmp.w   #2,d7                    ; Comparing 2 with d7 bc I want 2 tiles.
   blt     SpawnTile                ; If theres less than 2 we loop back upto spa
   rts
 
Two_Text     dc.b    '2',0




















*~Font name~Courier New~
*~Font size~14~
*~Tab type~1~
*~Tab size~4~
