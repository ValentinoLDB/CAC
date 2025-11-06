.data
CONTROL:       .word32 0x10000
DATA:          .word32 0x10008
color_pelota:  .word32 0x00FF0000, 0x00FF00FF, 0x0000FF00, 0x00FFFF00, 0x000000FF  ; Colores de las pelotitas
color_fondo:   .word32 0x00FFFFFF  ; Blanco

pos_x:         .word32 23, 10, 15, 20, 5    ; Coordenadas X de las pelotitas
pos_y:         .word32 1, 8, 12, 5, 2       ; Coordenadas Y de las pelotitas
dir_x:         .word32 1, -1, 1, -1, 1      ; Direcciones X de las pelotitas
dir_y:         .word32 1, 1, -1, -1, 1      ; Direcciones Y de las pelotitas

.text
        lwu    $s6, CONTROL($0)
        lwu    $s7, DATA($0)
        lwu    $v1, color_fondo($0)
        
        daddi  $s4, $0, 5      ; Comando para dibujar un punto

loop:
        ; Borra todas las pelotitas
        daddi  $t2, $0, 0
borrar:
        dmul    $t3, $t2, 4
        lwu    $s0, pos_x($t3)  ; Cargar X de la pelotita
        lwu    $s1, pos_y($t3)  ; Cargar Y de la pelotita
        sw     $v1, 0($s7)
        sb     $s0, 4($s7)
        sb     $s1, 5($s7)
        sd     $s4, 0($s6)
        daddi  $t2, $t2, 1
        daddi  $t4, $0, 5
        blt    $t2, $t4, borrar
        
        ; Mueve todas las pelotitas
        daddi  $t2, $0, 0
mover:
        mul    $t3, $t2, 4
        lwu    $s0, pos_x($t3)  ; Cargar X de la pelotita
        lwu    $s1, pos_y($t3)  ; Cargar Y de la pelotita
        lwu    $s2, dir_x($t3)  ; Cargar dirección X de la pelotita
        lwu    $s3, dir_y($t3)  ; Cargar dirección Y de la pelotita
        
        dadd   $s0, $s0, $s2    ; Mueve la pelotita en la dirección actual
        dadd   $s1, $s1, $s3
        
        ; Comprueba límites y cambia dirección si es necesario
        daddi  $t1, $0, 48
        slt    $t0, $t1, $s0
        dsll   $t0, $t0, 1
        dsub   $s2, $s2, $t0
        
        slt    $t0, $t1, $s1
        dsll   $t0, $t0, 1
        dsub   $s3, $s3, $t0
        
        slti   $t0, $s0, 1
        dsll   $t0, $t0, 1
        dadd   $s2, $s2, $t0
        
        slti   $t0, $s1, 1
        dsll   $t0, $t0, 1
        dadd   $s3, $s3, $t0
        
        sw     $s0, pos_x($t3)  ; Guarda nueva posición X
        sw     $s1, pos_y($t3)  ; Guarda nueva posición Y
        sw     $s2, dir_x($t3)  ; Guarda nueva dirección X
        sw     $s3, dir_y($t3)  ; Guarda nueva dirección Y
        daddi  $t2, $t2, 1
        daddi  $t4, $0, 5
        blt    $t2, $t4, mover
        
        ; Dibuja todas las pelotitas
        daddi  $t2, $0, 0
dibujar:
        mul    $t3, $t2, 4
        lwu    $s0, pos_x($t3)  ; Cargar X de la pelotita
        lwu    $s1, pos_y($t3)  ; Cargar Y de la pelotita
        lwu    $v0, color_pelota($t3)  ; Cargar color de la pelotita
        sw     $v0, 0($s7)
        sb     $s0, 4($s7)
        sb     $s1, 5($s7)
        sd     $s4, 0($s6)
        daddi  $t2, $t2, 1
        daddi  $t4, $0, 5
        blt    $t2, $t4, dibujar
        
        ; Demora
        daddi  $t0, $0, 500
demora:
        daddi  $t0, $t0, -1
        bnez   $t0, demora
        
        j loop
