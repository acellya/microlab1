            ORG     100H
            LJMP    START

START:      SETB    P1.7        ; Diode OFF (initial)
LOOP:       CPL     P1.7        ; Toggle diode
            MOV     A,#1        ; Delay count
            LCALL   DELAY_100MS
            SJMP    LOOP
            SJMP    $
