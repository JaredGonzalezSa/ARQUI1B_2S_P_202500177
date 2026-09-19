# Calculadora ARM64 en Ensamblador

Proyecto desarrollado como práctica de arquitectura de computadoras para implementar una calculadora interactiva de números enteros en lenguaje ensamblador ARM64 puro.

## Descripción

La aplicación presenta un menú en consola con las siguientes opciones:

1. Suma
2. Resta
3. Multiplicación
4. División entera
5. Potencia
6. Factorial
7. Salir

El programa solicita los operandos necesarios para cada operación, valida las entradas y evita errores comunes como:

- división entre cero;
- exponentes negativos;
- factorial de números negativos;
- opciones fuera del menú;
- entradas no válidas.

La lógica principal se encuentra en ensamblador AArch64, siguiendo los requisitos de la práctica: sin lógica principal en C, con menú, validaciones, ciclos, comparaciones y subrutinas.

## Objetivo

Desarrollar una calculadora completa de enteros con control de flujo, validaciones, manejo de entrada/salida por consola y uso de instrucciones de bajo nivel propias del conjunto ARM64.

## Estructura del proyecto

- `src/practica.s`: archivo principal con el menú y la lógica de la calculadora.
- `src/05_atoi.s`: conversión de cadena ASCII a entero.
- `src/06_itoa.s`: conversión de entero a cadena para imprimir resultados.
- `Makefile.arm64`: compilación nativa para Raspberry Pi / Linux ARM64.
- `Makefile.qemu`: compilación y ejecución con QEMU para sistemas x86_64.

## Operaciones implementadas

### 1. Suma
Suma dos enteros ingresados por el usuario.

### 2. Resta
Resta el segundo valor al primero.

### 3. Multiplicación
Multiplica dos enteros usando instrucciones aritméticas del procesador.

### 4. División entera
Realiza división entera y valida que el divisor no sea cero.

### 5. Potencia
Calcula la potencia mediante multiplicación repetida y exige exponente no negativo.

### 6. Factorial
Calcula el factorial con un ciclo iterativo y rechaza valores negativos.

### 7. Salir
Finaliza la ejecución del programa.

## Requisitos

### En Linux ARM64 nativo
- Raspberry Pi OS o Ubuntu ARM64
- GNU Assembler (`as`)
- GNU Linker (`ld`)

### En máquina x86_64 con emulación
- `aarch64-linux-gnu-as`
- `aarch64-linux-gnu-ld`
- `qemu-aarch64`

## Compilación y ejecución

### Opción 1: ejecutar en ARM64 nativo

```bash
make -f Makefile.arm64 SRC=src/practica.s run
```

### Opción 2: ejecutar con QEMU

```bash
make -f Makefile.qemu SRC=src/practica.s run
```

### También puede compilar sin ejecutar

```bash
make -f Makefile.arm64 SRC=src/practica.s
make -f Makefile.qemu SRC=src/practica.s
```

## Uso

1. Ejecuta el programa.
2. Selecciona una operación desde el menú.
3. Ingresa los valores solicitados.
4. Revisa el resultado mostrado en consola.
5. El programa vuelve al menú para continuar operando hasta elegir salir.

## Notas técnicas

- El programa usa lectura por consola con syscalls de Linux.
- Los textos del menú y mensajes de error se almacenan en memoria como cadenas.
- Las entradas se convierten de ASCII a entero mediante `atoi`.
- Los resultados se convierten a texto para su impresión con `itoa`.
- La estructura modular permite mantener el código más ordenado y reutilizable.