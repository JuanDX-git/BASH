#!/bin/bash

# Limpiar archivos viejos
archivo="caida_libre.dat"
> "$archivo"

# Variables iniciales
y=100
v=0
t=0
g=-9.81
dt=0.1

echo "Masa por defecto: 5 kg"
read -p "¿Desea cambiar la masa? (s/n): " opcion
if [ "$opcion" == "s" ]; then
    read -p "Ingrese la nueva masa en kg: " masa
else
    masa=5
fi

# Bucle while (Requisito: usar while)
# Requisito: usar bc -l para decimales
while [ "$(echo "$y > 0" | bc -l)" -eq 1 ] && [ "$(echo "$t <= 10" | bc -l)" -eq 1 ]; do
    
    # Cálculos lineales (Requisito: no usar funciones)
    v=$(echo "$v + ($g * $dt)" | bc -l)
    y=$(echo "$y + ($v * $dt)" | bc -l)

    # Corrección de suelo
    if [ "$(echo "$y < 0" | bc -l)" -eq 1 ]; then
        y=0
    fi

    echo "$t $y $v" >> "$archivo"
    t=$(echo "$t + $dt" | bc -l)
done

# Resumen usando printf (Requisito: usar printf)
printf "\n==========================================\n"
printf "         RESUMEN DE LA SIMULACIÓN         \n"
printf "==========================================\n"
printf " > Tiempo de vuelo:     %.2f s\n" "$t"
v_abs=$(echo "if ($v < 0) -($v) else $v" | bc -l)
printf " > Velocidad impacto:   %.2f m/s\n" "$v_abs"
ec=$(echo "0.5 * $masa * ($v * $v)" | bc -l)
printf " > Energía Cinética:    %.2f J\n" "$ec"
printf "==========================================\n\n"

# Requisito: Generar script de Gnuplot automáticamente (usando cat y heredoc)
# Requisito: PNG nombre caida_resistencia.png
cat > caida_resistencia.gp << EOF
set terminal pngcairo size 800,600
set output 'caida_resistencia.png'
set title 'Caída Libre - Resistencia'
set xlabel 'Tiempo (s)'
set ylabel 'Posición (y)'
set grid
plot '$archivo' using 1:2 with lines lw 3 title 'Altura'
EOF

gnuplot caida_resistencia.gp
printf "Simulación finalizada. Gráfico guardado como 'caida_resistencia.png'.\n"s