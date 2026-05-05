#!/bin/bash
# Script para compilar Audacity con soporte OpenVINO
# Uso: ./build.sh

set -e  # Salir si hay error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$SCRIPT_DIR/audacity-build"
SOURCE_DIR="$SCRIPT_DIR/audacity"

echo "=== Audacity OpenVINO Build Script ==="
echo "Build directory: $BUILD_DIR"

# Verificar dependencias
echo "Verificando dependencias..."

MISSING_DEPS=()
for cmd in cmake make gcc g++; do
    if ! command -v $cmd &> /dev/null; then
        MISSING_DEPS+=($cmd)
    fi
done

if [ ${#MISSING_DEPS[@]} -gt 0 ]; then
    echo "Faltan dependencias: ${MISSING_DEPS[*]}"
    echo "Instalar con: sudo pacman -S cmake make gcc"
    exit 1
fi

# Crear directorio de build
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

# Configurar
echo "Configurando CMake..."
cmake -G "Unix Makefiles" "$SOURCE_DIR" \
    -DCMAKE_BUILD_TYPE=Release \
    -Daudacity_has_vst3=OFF \
    -Daudacity_has_tests=OFF \
    2>&1 | tee cmake_output.log

# Compilar
echo "Compilando... (puede tardar 10-30 minutos)"
make -j$(nproc) 2>&1 | tee build_output.log

echo ""
echo "=== Compilación completada ==="
echo "Binario: $BUILD_DIR/Release/bin/audacity"
echo ""
echo "Para ejecutar sin instalar:"
echo "  export LD_LIBRARY_PATH=\"$BUILD_DIR/Release/lib/audacity:/usr/lib:\\$LD_LIBRARY_PATH\""
echo "  $BUILD_DIR/Release/bin/audacity"
echo ""
echo "Para instalar (requiere sudo):"
echo "  cd $BUILD_DIR && sudo make install"
