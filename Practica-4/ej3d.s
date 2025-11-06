.data
A:	.word 1
B:	.word 6
v:  .word 0
.code
ld	r2, B(r0) 
ld	r1, A(r0)
daddi r5,r0,0 ;desplazamiento
loop: 
    sd r1,v(r5) ;guardo en el vector
    daddi r5,r5,8 ;aumento el desplazamiento 
    daddi r2, r2, -1 
    dsll	r1, r1, 1
    bnez	r2, loop 
halt
