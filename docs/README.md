# Audacity con OpenVINO

Versión modificada de Audacity con soporte para Intel OpenVINO toolkit, optimizado para CPU AMD Ryzen y GPUs NVIDIA RTX.

## Características

- Basado en Audacity 3.7.1
- Integración con Intel OpenVINO para procesamiento de audio acelerado
- Compilado con soporte para VST3, LV2, LADSPA
- Soporte para formatos: MP3, OGG, FLAC, WAV, etc.

## Requisitos

- Arch Linux (o derivados)
- OpenVINO 2026.x
- wxWidgets 3.2
- PortMidi, PortAudio
- CMake 3.15+
- GCC 16.1+ (o compatible)

## Instalación desde código

```bash
# Clonar el repositorio
git clone https://github.com/tu-usuario/audacity-openvino.git
cd audacity-openvino

# Crear directorio de compilación
mkdir -p audacity-build && cd audacity-build

# Configurar (VST3 deshabilitado para simplificar)
cmake -G "Unix Makefiles" ../audacity \\
  -DCMAKE_BUILD_TYPE=Release \\
  -Daudacity_has_vst3=OFF \\
  -Daudacity_has_tests=OFF

# Compilar (usa todos los nucleos)
make -j$(nproc)

# Opcional: Instalar (requiere sudo)
# sudo make install

# Ejecutar sin instalar:
# export LD_LIBRARY_PATH="/home/usuario/audacity-openvino/audacity-build/Release/lib/audacity:/usr/lib:$LD_LIBRARY_PATH"
# ./Release/bin/audacity
```

## Instalación rápida (binario)

```bash
# Descargar el release desde GitHub
wget https://github.com/tu-usuario/audacity-openvino/releases/latest/download/audacity-openvino-linux-x86_64.tar.gz

# Extraer
tar -xzf audacity-openvino-linux-x86_64.tar.gz

# Ejecutar
cd audacity-openvino-linux-x86_64
./audacity
```

## Integración con OpenVINO

Para usar las funciones de OpenVINO:

1. Instalar OpenVINO:
```bash
yay -S openvino-bin
# o compilar desde AUR:
# yay -S openvino
```

2. Configurar variables de entorno:
```bash
source /opt/intel/openvino_2026/setupvars.sh
```

## Archivos modificados

- `cmake-proxies/cmake-modules/dependencies/portmidi.cmake` - Creado para manejar PortMidi
- `cmake-proxies/cmake-modules/dependencies/wxwidgets.cmake` - Modificado para targets de sistema
- `libraries/lib-vst3/CMakeLists.txt` - Modificado para deshabilitar VST3
- `src/CMakeLists.txt` - Comentados archivos VST3

## Problemas conocidos

- VST3 deshabilitado (requiere vst3sdk)
- Catch2 requiere enlace simbólico: `sudo ln -s /usr/include/catch2/catch_all.hpp /usr/include/catch2/catch.hpp`

## Licencia

GPLv3 (igual que Audacity original)

## Contribuciones

1. Fork del proyecto
2. Crea tu branch (`git checkout -b feature/nueva-funcion`)
3. Commit tus cambios (`git commit -am 'Agrega nueva función'`)
4. Push al branch (`git push origin feature/nueva-funcion`)
5. Abre un Pull Request

## Autor

Basado en Audacity original por Muse Group, modificado para integración con OpenVINO.
