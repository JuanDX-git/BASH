#!/bin/bash

read -p "Numero 1 : " n1
read -p "Numero 2 : " n2
read -p "Numero 3 : " n3
if [ $n1 -le $n2 ] && [ $n2 -le $n3 ]; then
    echo " Los numeros estan en orden ascendente ."

else 
    echo "Los numeros no estan en orden ascendente ."
fi
