.data
    base: .double 5.85
    altura: .double 13,47
    inmediato: .double 0.5
    res: .double 0.00
.code
    l.d f1,base($0)
    l.d f2,altura($0)
    l.d f3,inmediato($0)
    mul.d f4,f1,f2
    mul.d f5,f4,f3
    s.d f5,res($0)
halt
