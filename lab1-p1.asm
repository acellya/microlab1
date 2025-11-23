            ORG     100H
            LJMP    START       ; Jump to START label

START:      CLR     P1.7        ; Diode ON
            SJMP    $           ; Endless loop
