;Escribir un programa que recorra una TABLA de diez números enteros y determine cuántos elementos son mayores que X. El resultado debe almacenarse en una dirección etiquetada CANT. 
;El programa debe generar además otro arreglo llamado RES cuyos elementos sean ceros y unos. 
;Un ‘1’ indicará que el entero correspondiente en el arreglo TABLA es mayor que X, mientras que un ‘0’ indicará que es menor o igual.

.data
    TABLA: .word 1,2,3,4,5,6,7,8,9,10
    DIMF: .word 10
    RES: .word 0,0,0,0,0,0,0,0,0,0
    X: .word 5
    CANT: .word 0
.code
    dadd r1,r0,r0   ;r1: desplazamiento
    ld r2,DIMF(r0)  ;r2: DIMF
    ld r6,X(r0)     ;r6: X
    daddi r5,r0,1   ;r5:1 para poder cargar en RES despues
    dadd r3,r0,r0   ;r3:sumo cada vez que cumplan
    loop:
        ld r4,TABLA(r1)     ;obtengo el valor de la tabla con su correspondiente desplazamiento
        slt r7,r6,r4        ;verifico si es mayor a X(Compara r6 con r4, dejando r7=1 si r6 es menor que r4)
        beq r7,r0,SIGO      ;sino lo es SIGO
            daddi r3,r3,1   ;aumento r3
            sd r5,RES(r1)   ;modifico RES usando el mismo desplazamiento que con TABLA
        SIGO:               ;SIGO
        daddi r1,r1,8       ;aumento el desplazamiento
        daddi r2,r2,-1      ;reduzco DIMF
        bnez r2,loop        ;si no es 0, salto a loop
    sd r3,CANT(r0)          ;cargo en CANT r3    
halt