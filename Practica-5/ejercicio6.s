.data
    valor1:	.word	16
    valor2:	.word	4
    result:	.word	0

.text
    ld $a0,valor1($0)   ;pone en el argumento 0 valor 1
    ld $a1,valor2($0)   ;pone en el argumento 1 valor 2
    jal alapotencia;    Salta a la dirección rotulada a la potencia y copia en $ra la dirección de retorno
    sd $v0,result($0)   ;pone el valor devuelto en %v0 en result
    halt


    alapotencia: 
        daddi $v0,$0,1  ;suma 1 a $v0, arranca en 0
        lazo:
            slt $t1,$a1,$0  ;compara $a1 con cero, si $a1 menor a $0 pone 1 en $t1
            bnez $t1,terminar   ;si es distinto de cero termino
            daddi $a1,$a1,-1    ;disminuyo $a1 
            dmul $v0,$v0,$a0    ;multiplico $v0 con $a0:16*1=16*16:256*16:....
            j lazo
        terminar: 
            jr $ra
