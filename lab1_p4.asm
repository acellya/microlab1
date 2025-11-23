            ORG     100H
            LJMP    START

START:      MOV     P1,#11111111B   ; All OFF

LOOP:       XRL     P1,#10100000B   ; Toggle P1.7 and P1.5
            MOV     A,#5
            LCALL   DELAY_100MS
            SJMP    LOOP
            SJMP    $
