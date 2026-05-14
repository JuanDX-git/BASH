#!/bin/bash
# patrones_anidados.sh
# Este script debe:
# 1. Dibujar un triángulo de asteriscos de altura N
# 2. Dibujar un cuadrado de N x N con números
# 3. Generar la secuencia de Fibonacci hasta N términos
# 4. Encontrar números primos entre 1 y N usando bucles anidados

echo "=== GENERADOR DE PATRONES ==="
echo ""

# Pedir al usuario un número
read -p "Ingrese un número (N): " N

# Verificar que sea un número positivo
if [ $N -le 0 ] 
then
    echo "Error: N debe ser mayor que 0"
    exit 1
fi

echo ""
echo "=== 1. TRIÁNGULO DE ASTERISCOS (altura $N) ==="

# Bucle anidado para dibujar triángulo
for ((i=1; i<=N; i++))
do
    for ((j=1; j<=i; j++))
    do
        echo -n "*"
    done
    echo ""   # Salto de línea
done

echo ""
echo "=== 2. CUADRADO DE NÚMEROS ($N x $N) ==="

# Bucle anidado para cuadrado de números
for ((i=1; i<=N; i++))
do
    for ((j=1; j<=N; j++))
    do
        printf "%3d " $((i * j))
    done
    echo ""
done # dnoe reemplazado por done que impedia que el bucle se ejecute correctamente   

echo ""
echo "=== 3. SECUENCIA DE FIBONACCI (primeros $N términos) ==="

# Generar Fibonacci
a=0
b=1
echo -n "Fibonacci: $a $b"

for ((i=3; i<=N; i++))
do
    c=$((a + b))
    echo -n " $c"
    a=$b
    b=$c
done
echo ""   # Salto de línea

echo ""
echo "=== 4. NÚMEROS PRIMOS entre 1 y $N ==="

echo -n "Números primos: "

for ((num=2; num<=N; num++))
do # Faltaba el do que es necesario para que el bucle se ejecute correctamente
    es_primo=1  # 1 = verdadero, 0 = falso
    
    # Bucle anidado para verificar divisibilidad
    for ((divisor=2; divisor<num; divisor++))
    do # Faltaba el do que es necesario para que el bucle se ejecute correctamente
        if [ $((num % divisor)) -eq 0 ] ; then # Faltaba el then que es necesario para que el if se ejecute correctamente  
            es_primo=0
            break
        fi
    done   
    
    if [ $es_primo -eq 1 ] ; then
        echo -n "$num "   
    fi
done
echo ""

echo ""
echo "=== 5. PIRÁMIDE INVERSA DE NÚMEROS ==="

# Bucle anidado para pirámide invertida
for ((i=N; i>=1; i--))
do # Faltaba el do que es necesario para que el bucle se ejecute correctamente
    for ((j=1; j<=i; j++))
    do # Faltaba el do que es necesario para que el bucle se ejecute correctamente
        echo -n "$j "
    done # Faltaba el done que es necesario para que el bucle se ejecute correctamente y cerrar el bucle anidado

    echo ""
done   #dnoe reemplazado por done que impide que el bucle se ejcute correctamente
echo ""
echo "=== 6. MATRIZ IDENTIDAD ($N x $N) ==="

# Bucle anidado para matriz identidad
for ((i=1; i<=N; i++))
do
    for ((j=1; j<=N; j++))
    do
        if [ $i -eq $j ]; then
            echo -n "1 "
        else
            echo -n "0 "
        fi
    done
    echo ""
done   

echo ""
echo "=== FIN DEL PROGRAMA ==="