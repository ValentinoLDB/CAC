.data
 
tabla: .word 20, 1, 14, 3, 2, 58, 18, 7, 12, 11
num: .word 7
long: .word 10

.code
ld	r1, long(r0) ; pongo en r1 el tamaño del vector(10)
ld	r2, num(r0) ; pongo en r2 num(7)
dadd	r3, r0, r0 ; pongo en r3 el valor 0 va a ser un desplazamiento
dadd	r10, r0, r0 ;pongo en r10 el valor 0
NOP
loop: ld	r4, tabla(r3) ;cargo en r4 el valor de la tabla + desplazamiento 
nop
nop
nop
bne	r4, r2, listo; comparo que el valor de r4 sea igual a r2(7), si lo es salto a listo 
daddi r1, r1, -1; reduzco r1(cantidad de repeticiones faltantes) 
daddi r3, r3, 8 ; aumento el desplazamiento
bnez	r1, loop; mientras r1 no sea 0 salto a loop
j	fin; no encontre el valor en tabla, salto a fin
listo: daddi r10, r0, 1; si encontre el valor en la tabla lo indico poniendo en r10 un 1 
fin:	halt
