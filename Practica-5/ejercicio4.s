.data
    altura: .double 1.73
    peso: .double 75.5
    imc: .double 0.0
    estado: .word 0
    cota1: .double 18.5 
    cota2: .double 25.0
    cota3: .double 30.0

.code
    l.d f1,altura(r0)
    l.d f2,peso(r0)
    mul.d f1,f1,f1;obtengo la altura al cuadrado
    div.d f3,f2,f1;en f3 me queda el imc
    
    ;comparo si es menor a 18.5
    l.d f4,cota1(r0)
    c.lt.d f3,f4;IMC<18.5
    bc1f sigo1;si es falso sigo
    daddi r1,r0,1;era verdad cargo 1
    j fin 
    sigo1:
        ;comparo si es mayor o igual a 30
        l.d f4,cota3($zero);    
        c.le.d f4,f3;comparo si >=30; 30<=IMC false --> 
        bc1f sigo2
        daddi r1,r0,4
        j fin
        sigo2:
            ;comparo si es<25
            l.d f4,cota2($zero)
            c.lt.d f3,f4
            bc1f sigo3
            daddi r1,r0,2
            j fin
            sigo3:
                ;era menor que 30 y mayor que 25
                daddi r1,r0,3
    fin:
    s.d f3,imc($zero)
    sd r1,estado($zero)
    halt
