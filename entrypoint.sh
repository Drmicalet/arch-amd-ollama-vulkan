#!/bin/bash
set -e
echo "=== Ollama Vulkan Edition ==="
echo "Fecha: $(date)"
echo "Verificando Vulkan..."
vulkaninfo --summary 2>/dev/null | head -5 || echo "Vulkan no detectado"
echo "Dispositivos:"
ls -la /dev/dri/ 2>/dev/null || echo "No hay /dev/dri"
echo "Iniciando Ollama con OLLAMA_VULKAN=1..."
exec ollama serve
