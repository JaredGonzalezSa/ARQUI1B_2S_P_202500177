// Convierte texto ASCII a Entero (Soporta negativos)
// Entrada: x21 = direccion de memoria del texto
// Salida:  x10 = numero convertido

atoi:
    mov x10, #0             // resultado = 0
    mov x5, #10             // base 10
    mov x7, #0              // bandera de numero activo
    mov x11, #1             // bandera de signo: 1 por defecto (positivo)

    // Verificar si el primer caracter es el signo negativo '-'
    ldrb w23, [x21]
    cmp w23, '-'
    bne atoi_read           // Si no es negativo, saltar al bucle
    mov x11, #-1            // Si es negativo, asignar bandera -1
    add x21, x21, #1        // Avanzar el puntero 1 byte para omitir el '-'

atoi_read:
    ldrb w23, [x21], #1     // Leer caracter y avanzar puntero
    cmp w23, '0'
    blt atoi_end            // Si es menor que '0', terminar
    cmp w23, '9'
    bgt atoi_end            // Si es mayor que '9', terminar

    sub w23, w23, '0'       // Convertir ASCII a valor numérico
    mov x4, x10
    mul x10, x4, x5         // resultado = resultado * 10
    add x10, x10, x23       // resultado = resultado + digito
    mov x7, #1
    b atoi_read

atoi_end:
    mul x10, x10, x11       // Aplicar el signo al resultado final
    ret
