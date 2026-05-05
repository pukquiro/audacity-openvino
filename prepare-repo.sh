#!/bin/bash
# Prepara el repositorio para GitHub

echo "=== Preparando repo para GitHub ==="
echo ""

# Verificar si git está inicializado
if [ ! -d ".git" ]; then
    echo "Inicializando repositorio Git..."
    git init
    git branch -M main
fi

# Verificar estado
echo "Estado actual:"
git status --short

echo ""
echo "=== Archivos a incluir ==="
echo ""

# Crear estructura de directorios
mkdir -p docs/
mv *.md docs/ 2>/dev/null || true
mv build.sh install.sh .gitignore docs/ 2>/dev/null || true

echo "Estructura creada:"
tree -L 2 -I 'audacity-build|build|*.tar.gz' 2>/dev/null || ls -la

echo ""
echo "=== Siguientes pasos ==="
echo ""
echo "1. Crear repositorio en GitHub (https://github.com/new)"
echo "   Nombre sugerido: audacity-openvino"
echo ""
echo "2. Agregar archivos al repo:"
echo "   git add ."
echo "   git commit -m 'Initial commit: Audacity with OpenVINO support'"
echo ""
echo "3. Conectar con GitHub:"
echo "   git remote add origin https://github.com/TU_USUARIO/audacity-openvino.git"
echo "   git push -u origin main"
echo ""
echo "4. Crear un Release con el binario:"
echo "   - Ve a Releases -> Create new release"
echo "   - Tag: v3.7.1-openvino"
echo "   - Subir: audacity-openvino-linux-x86_64.tar.gz"
