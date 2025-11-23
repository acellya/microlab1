            ORG     100H
            LJMP    START

START:      LCALL   LCD_CLR

; BANK0 (RS1=0, RS0=0)
            CLR     RS1
            CLR     RS0
            MOV     A,#0
            LCALL   WRITE_HEX

; BANK1 (RS1=0, RS0=1)
            CLR     RS1
            SETB    RS0
            MOV     A,#1
            LCALL   WRITE_HEX

; BANK2 (RS1=1, RS0=0)
            SETB    RS1
            CLR     RS0
            MOV     A,#2
            LCALL   WRITE_HEX

; BANK3 (RS1=1, RS0=1)
            SETB    RS1
            SETB    RS0
            MOV     A,#3
            LCALL   WRITE_HEX

            SJMP    $
 