.data
    A: .word 7
    B: .word 6
    C: .word 8
    D: .word 0
.code

    ld r1,A(r0)
    ld r2,B(r0)
    ld r3,C(r0)
    dadd r4,r0,r0
    bne r1,r2,sig1  ;A y B si no es 0 salto a sig1
    daddi r4,r4,2   ;sumo +2
    bne r2,r3,sig1  ;B y C si no es 0 salto a sig1
    daddi r4,r4,1   ;sumo +1
    j fin           ;salto a fin
    sig1:           ;sig1
    bne r1,r3,sig2  ;A Y C si no es 0 salto a sig 2
    daddi r4,r4,2   ;sumo +2
    sig2:           ;sig2
    bne r2,r3,fin   ;B y C si no es 0 salto a fin
    daddi r4,r4,2   ;sumo+2
    fin:            ;fin
    sd r4,D(r0)     ;almaceno en memoria D cuantos son iguales entre si 

halt