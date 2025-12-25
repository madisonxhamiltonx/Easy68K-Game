*-----------------------------------------------------------
* Title      : Starting Set Up
* Written by : Madison Hamilton
* Date       : 01/28/25
* Description: Turns off keyboard echo and turns on double buffering.
*              Also starts seedRandomNumber
*-----------------------------------------------------------
SetUp:
    * Setting screen dimentions to 900x900 
    moveq.l #SET_SCREEN_SIZE,d0         
    move.l  #Screen_Width,d1            ; Screen width goes into d1
    swap    d1                          ; Swaps upper and lower word
    move.w  #Screen_Height,d1           ; Load screen width into lower word of d1 
    trap    #15 
    * TURNING OFF KEYBOARD ECHO  
    move.b      #KEYBOARD_ECHO,d0
    move.b      #TURN_OFF_KEYBOARD_ECHO,d1
    trap        #15
    * TURNING ON DOUBLE BUFFERING
    move.b      #DOUBLE_BUFFERING,d0        ; Double buffering trap code
    move.b      #DOUBLE_BUFF_ON, d1         ; Code to turn double buffering on
    trap        #15
    jsr         InitTitleAudio
    jsr         seedRandomNumber
    * WARMING UP RANDOM # GENERATOR
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    jsr         getRandomByteIntod6
    rts
    















*~Font name~Courier New~
*~Font size~14~
*~Tab type~1~
*~Tab size~4~
