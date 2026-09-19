.global _start

.section .data
    // --- Textos del Menú ---
    msg_menu:
        .ascii "\n=== CALCULADORA ARM64 ===\n"
        .ascii "1. Suma\n"
        .ascii "2. Resta\n"
        .ascii "3. Multiplicacion\n"
        .ascii "4. Division Entera\n"
        .ascii "5. Potencia\n"
        .ascii "6. Factorial\n"
        .ascii "7. Salir\n"
        .ascii "Seleccione una opcion: "
    msg_menu_len = . - msg_menu
    
    msg_invalido:
        .ascii "Opcion no valida. Intente de nuevo.\n"
    msg_invalido_len = . - msg_invalido

    msg_primer:
        .ascii "Ingrese el primer numero: "
    msg_primer_len = . - msg_primer

    msg_segundo:
        .ascii "Ingrese el segundo numero: "
    msg_segundo_len = . - msg_segundo
    
    msg_pedir_base:
        .ascii "Ingrese la base: "
    len_pedir_base = . - msg_pedir_base

    msg_pedir_exp:
        .ascii "Ingrese el exponente: "
    len_pedir_exp = . - msg_pedir_exp

    msg_pedir_fact:
        .ascii "Ingrese el numero para el factorial: "
    len_pedir_fact = . - msg_pedir_fact

    msg_div_cero:
        .ascii "Error: No se puede dividir entre cero. Intente de nuevo.\n"
    msg_div_cero_len = . - msg_div_cero

    msg_exp_neg:
        .ascii "Error: El exponente no puede ser negativo.\n"
    msg_exp_neg_len = . - msg_exp_neg

    msg_fact_neg:
        .ascii "Error: El factorial solo acepta numeros positivos o cero.\n"
    msg_fact_neg_len = . - msg_fact_neg

    msg_resultado:  
        .ascii "Resultado: "
    msg_resultado_len = . - msg_resultado

    newline:
        .ascii "\n"

.section .bss
    // Buffers de memoria
    input_buffer:  .skip 64
    output_buffer: .skip 64

.section .text

_start:
    // Mostrar el menú
    ldr x1, =msg_menu
    mov x2, msg_menu_len
    bl print
    bl read

    ldr x1, =input_buffer
    ldrb w0, [x1]

    // Direccionar la ejecución
    cmp w0, '1'
    beq opcion_suma
    cmp w0, '2'
    beq opcion_resta
    cmp w0, '3'
    beq opcion_multiplicacion
    cmp w0, '4'
    beq opcion_division
    cmp w0, '5'
    beq opcion_potencia      
    cmp w0, '6'
    beq opcion_factorial     
    cmp w0, '7'
    beq exit

    ldr x1, =msg_invalido
    mov x2, msg_invalido_len
    bl print
    b _start

// ==========================================
// SELECCIÓN DE OPERACIÓN 1 a 4
// ==========================================
opcion_suma:
    mov x22, #1
    b read_numbers

opcion_resta:
    mov x22, #2
    b read_numbers

opcion_multiplicacion:
    mov x22, #3
    b read_numbers

opcion_division:
    mov x22, #4
    b read_numbers

read_numbers:
    ldr x1, =msg_primer
    mov x2, msg_primer_len
    bl print
    bl read
    ldr x21, =input_buffer
    bl atoi    
    mov x20, x10

pedir_segundo:
    ldr x1, =msg_segundo
    mov x2, msg_segundo_len
    bl print
    bl read
    ldr x21, =input_buffer
    bl atoi
    mov x21, x10

    cmp x22, #1
    beq do_suma
    cmp x22, #2
    beq do_resta
    cmp x22, #3
    beq do_multiplicacion
    cmp x22, #4
    beq do_division

do_suma:
    add x20, x20, x21
    b print_result

do_resta:
    sub x20, x20, x21
    b print_result

do_multiplicacion:
    mul x20, x20, x21
    b print_result

do_division:
    cmp x21, #0
    bne division_segura       
    ldr x1, =msg_div_cero
    mov x2, msg_div_cero_len
    bl print
    b pedir_segundo           

division_segura:
    sdiv x20, x20, x21        
    b print_result

// ==========================================
// OPERACIÓN 5: POTENCIA
// ==========================================
opcion_potencia:
    ldr x1, =msg_pedir_base
    mov x2, len_pedir_base
    bl print
    bl read
    ldr x21, =input_buffer
    bl atoi
    mov x20, x10                

pedir_exponente:
    ldr x1, =msg_pedir_exp
    mov x2, len_pedir_exp
    bl print
    bl read
    ldr x21, =input_buffer
    bl atoi
    mov x21, x10                

    cmp x21, #0
    bge iniciar_potencia        
    ldr x1, =msg_exp_neg
    mov x2, msg_exp_neg_len
    bl print
    b pedir_exponente

iniciar_potencia:
    mov x19, #1
    
ciclo_potencia:
    cbz x21, fin_potencia
    mul x19, x19, x20           
    sub x21, x21, #1            
    b ciclo_potencia            

fin_potencia:
    mov x20, x19                
    b print_result

// ==========================================
// OPERACIÓN 6: FACTORIAL
// ==========================================
opcion_factorial:
pedir_num_fact:
    ldr x1, =msg_pedir_fact
    mov x2, len_pedir_fact
    bl print
    bl read
    ldr x21, =input_buffer
    bl atoi
    mov x20, x10                

    cmp x20, #0
    bge iniciar_factorial
    ldr x1, =msg_fact_neg
    mov x2, msg_fact_neg_len
    bl print
    b pedir_num_fact

iniciar_factorial:
    mov x19, #1

ciclo_factorial:
    cbz x20, fin_factorial
    mul x19, x19, x20           
    sub x20, x20, #1            
    b ciclo_factorial

fin_factorial:
    mov x20, x19                
    b print_result

// ==========================================
// IMPRESIÓN Y SALIDA (I/O)
// ==========================================
print_result:
    ldr x1, =msg_resultado
    mov x2, msg_resultado_len
    bl print
    mov x0, x20
    ldr x1, =output_buffer
    add x1, x1, #64
    bl itoa
    bl print
    ldr x1, =newline
    mov x2, #1
    bl print
    b _start

read:
    mov x0, #0
    ldr x1, =input_buffer   
    mov x2, #64             
    mov x8, #63
    svc #0                  
    ret

print:
    mov x0, #1
    mov x8, #64
    svc #0
    ret

exit:
    mov x0, #0
    mov x8, #93
    svc #0

// ==========================================
// MÓDULOS EXTERNOS
// ==========================================
.include "src/05_atoi.s"
.include "src/06_itoa.s"