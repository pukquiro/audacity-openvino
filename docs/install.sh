#!/bin/bash
# Instalador rápido para Audacity con OpenVINO

set -e

echo "=== Instalador de Audacity OpenVINO ==="
echo ""

# Verificar si está compilado
if [ ! -f "Release/bin/audacity" ] && [ ! -f "audacity-build/Release/bin/audacity" ]; then
    echo "No se encontró el binario compilado."
    echo "Por favor ejecuta build.sh primero o descarga el release."
    exit 1
fi

# Crear directorio de trabajo
WORK_DIR="$(pwd)"
if [ -d "audacity-build/Release" ]; then
    WORK_DIR="$WORK_DIR/audacity-build/Release"
else
    WORK_DIR="$WORK_DIR/Release"
fi

# Crear script de ejecución
echo "Creando script de ejecución..."
mkdir -p ~/.local/bin

cat > ~/.local/bin/audacity-openvino << 'EOF'
#!/bin/bash
export LD_LIBRARY_PATH="/home/seneko/audacity-openvino/audacity-build/Release/lib/audacity:/usr/lib:$LD_LIBRARY_PATH"
exec /home/seneko/audacity-openvino/audacity-build/Release/bin/audacity "$@"
EOF

# Reemplazar HOME por el home del usuario real
sed -i "s|/home/seneko|$HOME|g" ~/.local/bin/audacity-openvino

chmod +x ~/.local/bin/audacity-openvino

echo ""
echo "=== Instalación completada ==="
echo ""
echo "Para ejecutar:"
echo "  audacity-openvino"
echo ""
echo "O directamente:"
echo "  $WORK_DIR/bin/audacity"
echo ""
echo "NOTA: Asegúrate de que ~/.local/bin está en tu PATH"
echo "  echo 'export PATH=\"$HOME/.local/bin:$PATH\"' >> ~/.bashrc"
