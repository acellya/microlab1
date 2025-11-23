            ORG     100H
            LJMP    START

START:      SETB    P1.7        ; LED OFF
            SETB    P1.5        ; BUZZER OFF

LOOP:       CLR     P1.7        ; LED ON
            SETB    P1.5        ; BUZZER OFF
            MOV     A,#5
            LCALL   DELAY_100MS

            SETB    P1.7        ; LED OFF
            CLR     P1.5        ; BUZZER ON
            MOV     A,#5
            LCALL   DELAY_100MS

            SJMP    LOOP
            SJMP    $
