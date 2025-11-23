            ORG     100H
            LJMP    START

START:      SETB    RS1
            SETB    RS0          ; Select BANK3

            MOV     R0,#0
            MOV     R1,#1
            MOV     R2,#2
            MOV     R3,#3
            MOV     R4,#4
            MOV     R5,#5
            MOV     R6,#6
            MOV     R7,#7

            LCALL   LCD_CLR
            MOV     A,R5
            LCALL   WRITE_HEX

            SJMP    $

