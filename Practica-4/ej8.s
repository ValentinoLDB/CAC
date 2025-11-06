.data                             ;ORG 1000H
    A: .word 5                    ;  A db 5
    B: .word 3                    ;  B db 3
    RES: .word 0                  ;  RES db ?

.code                             ;ORG 2000H

    ld r1,A(r0)                   ;  MOV AH, A
    ld r2,B(r0)                   ;  MOV AL,B
    dadd r3,r0,r0                 ;  MOV DH,0
    loop:
        beq r2,r0,fin
        daddi r2,r2,-1            ;  DEC AL
        dadd r3,r3,r1             ;  BUCLE:ADD DH,AH
        j loop
        NOP                       ;  Es inevitable poner un nop, puesto que al tener 2 saltos y 2 instrucciones, si o si se me ejecutara el dadd r3,r3,r1 una vez de mas
    fin: 
    sd r3,RES(r0)                 ;  MOV RES,DH

halt                ;HLT
                    ;END