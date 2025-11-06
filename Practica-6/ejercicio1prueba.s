.data  
    CONTROL: .word32 0x10000 
    DATA: .word32 0x10008
    texto: .space 256  ; Espacio suficiente para el mensaje a leer   
.text  
    lwu $s0, DATA(r0) ; $s0 = dirección de DATA 
    lwu $s1, CONTROL(r0) ; $s1 = dirección de CONTROL 
    dadd $t2,$zero,$zero;desplazamiento
    daddi $t3,$zero,13;valor de enter (ASCII del Enter)
    daddi $t0,$zero,9  ; Comando de lectura

leer:
    sd $t0,0($s1)   ;mando para leer
    ld $t1,0($s0)   ;recupero lo leido
    beq $t1,$t3,imprimir
    sb $t1,texto($t2);guardo el caracter en la cadena
    daddi $t2,$t2,1;aumento desplazamiento
    j leer    

imprimir:
    sb $zero,texto($t2) ; Añadir el terminador de cadena (0x00) al final
    daddi $t0, $0, texto ; $t0 = dirección del mensaje a mostrar  
    sd $t0, 0($s0) ; DATA recibe el puntero al comienzo del mensaje     
    daddi $t0, $0, 6 ; $t0 = 6 -> función 6: limpiar pantalla alfanumérica  
    sd $t0, 0($s1) ; CONTROL recibe 6 y limpia la pantalla   
    daddi $t0, $0, 4 ; $t0 = 4 -> función 4: salida de una cadena ASCII  
    sd $t0, 0($s1) ; CONTROL recibe 4 y produce la salida del mensaje  
halt 
