;while a > 0 do begin
;x := x + y; a := a - 1;
;end;

.code
    dadd r1,r0,r0;simulo que este es x, con valor de arranque 0, ya que no me dicen con que arranca
    daddi r2,r0,5;simulo que este es y, con valor de arranque 5, lo mismo
    daddi r3,r0,6;simulo que este es a, con valor de arranque 6, lo mismo
    daddi r4,r0,1
    slt r7,r0,r3
    loop:
        bne r7,r4,fin
        daddi r3,r3,-1  ;a := a - 1; es cierto que esta la va a ejecutar una de mas, yo interpreto que a, no importa, que lo que importa es x, y a es solo para iterar
        dadd  r1,r1,r2  ;x := x + y
        j loop
        slt r7,r0,r3 
    fin:
    halt
