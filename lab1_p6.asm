            ORG     100H
            LJMP    START

START:      MOV     R0,#040H
            MOV     R1,#10
CLR_LOOP:   MOV     @R0,#00H
            INC     R0
            DJNZ    R1,CLR_LOOP
            SJMP    $