#!/bin/bash

# ==========================================
# SIMULACIÓN DE CAÍDA LIBRE (VERSIÓN AUTOMATIZADA y CON AWK )
# ==========================================

# 1. Preguntar masa
read -p "Ingrese la masa del objeto en kg (Enter para 5 kg): " input_masa
m=${input_masa:-5}

# 2. Inicializar variables
y=100.0
v=0.0
t=0.0
dt=0.1
g=-9.81
archivo_datos="datos_caida.dat"

# 3. Crear archivo de datos
echo "# Tiempo(s) Posicion(m) Velocidad(m/s)" > "$archivo_datos"

echo "------------------------------------------------"
echo "Iniciando simulación física..."
echo "------------------------------------------------"

# 4. Bucle while (y > 0 y t <= 10)
while [ $(awk -v y="$y" -v t="$t" 'BEGIN {print (y > 0 && t <= 10) ? 1 : 0}') -eq 1 ]; do
    
    # Calcular aceleración (a = F/m -> (m*g)/m = g)
    a=$(awk -v m="$m" -v g="$g" 'BEGIN {print (m * g) / m}')
    
    # Actualizar v = v + (a * dt)
    v=$(awk -v v="$v" -v a="$a" -v dt="$dt" 'BEGIN {print v + (a * dt)}')
    
    # Actualizar y = y + (v * dt)
    y=$(awk -v y="$y" -v v="$v" -v dt="$dt" 'BEGIN {print y + (v * dt)}')
    
    # Corregir si es negativa
    y=$(awk -v y="$y" 'BEGIN {print (y < 0) ? 0 : y}')
    
    # Guardar
    echo "$t $y $v" >> "$archivo_datos"
    
    # Incrementar tiempo
    t=$(awk -v t="$t" -v dt="$dt" 'BEGIN {print t + dt}')
done

echo "Simulación finalizada. Datos guardados en $archivo_datos"

# --- RESUMEN DE RESULTADOS ---
echo ""
echo "================================================"
echo "          RESUMEN DE LA SIMULACIÓN"
echo "================================================"
echo " Masa del objeto:     $m kg"
echo " Tiempo total:        $t s"
echo " Velocidad final:     $v m/s"
echo " Altura inicial:      100 m"
echo " Archivo de datos:    $archivo_datos"
echo "================================================"
echo ""

# 5. Preguntar si graficar
read -p "¿Desea graficar los resultados? (s/n): " respuesta_grafica

if [[ "$respuesta_grafica" == "s" || "$respuesta_grafica" == "S" ]]; then
    archivo_plot="script_grafica.p"
    archivo_imagen="grafica_caida.png"

    cat << EOF > "$archivo_plot"
set title "Caída Libre (Masa: $m kg)"
set xlabel "Tiempo (s)"
set ylabel "Posición (m)"
set grid
set terminal pngcairo size 800,600
set output '$archivo_imagen'
plot "$archivo_datos" using 1:2 with linespoints ls 1 title "Trayectoria"
EOF

    if command -v gnuplot &> /dev/null; then
        gnuplot "$archivo_plot"
        echo "Gráfica generada: $archivo_imagen"
        
        # --- AQUÍ ESTÁ LA MAGIA ---
        # El comando 'start' abre el archivo con la app predeterminada de Windows
        start "$archivo_imagen"
    else
        echo "Error: Gnuplot no está instalado."
    fi
else
    echo "Gráfica omitida."
fi