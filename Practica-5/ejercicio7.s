.data
    M:  .word 18
    tabla: .word 16,19,17,20,23,18,19
    DIMF: .word 7
    result: .word 0

.code
    ld $a0,M($zero)
    ld $a1,tabla($zero)
    ld $a2,DIMF($zero)

    jal Mayores
    sb $v0,result($r0)

halt

    Mayores:
    dadd $t0,$zero,$zero    ;desplazamiento
    dadd $v0,$zero,$zero    ;devolver
    loop:
        beqz $a2,fin        ;finalizo cuando lenght sea 0
        ld $t1,tabla($t0)   ;obtengo el valor en la tabla
        slt $t2,$a0,$t1     ;M<X
        beqz $t2, sigo
            daddi $v0,$v0,1
        sigo:
            daddi $t0,$t0,8
            daddi $a2,$a2,-1
            j loop
    fin:        
        jr $ra