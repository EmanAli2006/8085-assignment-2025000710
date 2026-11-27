; Name: Eman Ali Mohamed Ali
; Student ID: 2025000710
; Section: 1
; Question: Q3 - Count Even and Odd Numbers

        LDA 2500H
        MOV B,A

        LXI H,2501H

        MVI C,00H
        MVI D,00H

LOOP:
        MOV A,B
        ORA A
        JZ DONE

        MOV A,M
        ANI 01H

        JNZ ODD

        INR C
        JMP NEXT

ODD:
        INR D

NEXT:
        INX H
        DCR B
        JMP LOOP

DONE:
        MOV A,C
        STA 2600H

        MOV A,D
        STA 2601H

        HLT
