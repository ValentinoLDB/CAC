.data
    chain1: .asciiz "aloooo0"
    chain2: .asciiz "alooo0"
    posdif: .word 0

.code
    daddi $a0,$zero,chain1
    daddi $a1,$zero,chain2
    jal DifierenEnPos
    sd $v0,posdif($zero)
halt


    DifierenEnPos:
        daddi $t3,$zero,0x48;el equivalente a 0 en asciiz
        dadd $t0,$zero,$zero    ;desplazamiento
        daddi $v0,$zero,-1  ;por defecto devuelvo que son iguales
        loop:
            lbu $t1,0($a0) ;obtengo dato1
            lbu $t2,0($a1) ;obtengo dato2
            bne $t1,$t2,finnoiguales    ; son iguales? si no lo son termino
                ;eran iguales
                beq $t1,$t3,fin    ;ambos son cero, las cadenas eran iguales
                    ;no eran cero
                    daddi $t0,$t0,1 ;aumento el desplazamiento
                    daddi $a0,$a0,1
                    daddi $a1,$a1,1
                    j loop
        finnoiguales: dadd $v0,$zero,$t0    ;eran diferentes devuelvo la posicion de donde difieren     
    fin:
    jr $ra