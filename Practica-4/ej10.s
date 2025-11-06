.data
    cadena: .asciiz "adbdcdedfdgdhdid"	; cadena a analizar
    car:	.asciiz "d"	    ; caracter buscado
    cant:	.word 0	        ; cantidad de veces que se repite el caracter car en cadena.

    DIMF: .word 16          ;dimension de cadena
.code
    dadd r1,r0,r0;          ;desplazamiento
    ld r2,DIMF(r0)          ;la dimension de cadena
    dadd r3,r0,r0           ;cantidad de apariciones para posteriormente cargarlo en memoria
    lbu r4,car(r0)          ;caracter a buscar
    loop:
        lbu r5,cadena(r1)   ;cargo el caracter desde cadena
        bne r5,r4,SIGO      ;lo comparo con el caracter buscado, si no es igual sigo
            daddi r3,r3,1   ;era igual aumento el contador
        SIGO:
        daddi r1,r1,1       ;aumento el desplazamiento
        daddi r2,r2,-1      ;disminuyo DIMF
        bnez r2,loop        ;si no es cero loopeo
    sd r3,cant(r0)          ;cargo en memoria cant
    halt