.data
valor:	.word 10
result:	.word 0

.text
daddi $sp, $0, 0x400	; Inicializa el puntero al tope de la pila (1)
ld	$a0, valor($0)
jal	factorial
sd	$v0, result($0)
halt

factorial:
    
    
    ;pusheo valores que voy a usar y tienen que ser salvados
    daddi $sp,$sp,-8
    sd $ra,0($sp)
    daddi $sp,$sp,-8
    sd $s0,0($sp)
    
    
    dadd $s0,$a0,$zero;le pongo a s0 el valor pasado
    daddi $a0,$a0,-1; dismininyo en 1 el valor pasado y lo paso
    bnez $a0, sigo
        daddi $v0,$zero,1
        j finfactorial
    sigo:
    jal factorial
    dmul $v0,$s0,$v0;recupero en v0 el dato y lo multiplico por el valor original pasado a esta instancia
    
    finfactorial:
    ;despusheo
    ld $s0,0($sp)
    daddi $sp,$sp,8
    ld $ra,0($sp)
    daddi $sp,$sp,8
    
    jr $ra
