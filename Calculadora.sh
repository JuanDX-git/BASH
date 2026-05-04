bash

nano calculadora.sh

#!/bin/bash

echo "Calculadora Simples"
echo -n "Ingrese el primer número: "
read num1
echo -n "Ingrese el segundo número: "
read num2 

selecion operacion in "Suma" "Resta" "Multiplicación" "División"
do
    case $operacion in
        "Suma")
            resultado=$(echo "$num1 + $num2" | bc)
            echo "El resultado de la suma es: $resultado"
            ;;
        "Resta")
            resultado=$(echo "$num1 - $num2" | bc)
            echo "El resultado de la resta es: $resultado"
            ;;
        "Multiplicación")
            resultado=$(echo "$num1 * $num2" | bc)
            echo "El resultado de la multiplicación es: $resultado"
            ;;
        "División")
            if [ "$num2" -ne 0 ]; then
                resultado=$(echo "scale=2; $num1 / $num2" | bc)
                echo "El resultado de la división es: $resultado"
            else
                echo "Error: No se puede dividir por cero indeterminacion."
            fi
            ;;
        *)
            echo "Opción no válida."
            ;;
    esac
    break
done  

