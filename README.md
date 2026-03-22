arch-amd-ollama-vulkan
Ollama con soporte Vulkan para GPUs AMD en K3s. Alternativa estable a ROCm.

Imagen
podman pull ghcr.io/drmicalet/arch-amd-ollama-vulkan:latest
Importar en K3s
bash

# Descargar y etiquetar para K3s
podman pull ghcr.io/drmicalet/arch-amd-ollama-vulkan:latest
podman tag ghcr.io/drmicalet/arch-amd-ollama-vulkan:latest localhost/mlai/arch-amd-ollama-vulkan:v1

# Importar en K3s
podman save -o arch-amd-ollama-vulkan.tar localhost/mlai/arch-amd-ollama-vulkan:v1
sudo k3s ctr images import arch-amd-ollama-vulkan.tar
Uso con Podman/Docker
bash

podman run -d \
  --name ollama-vulkan \
  --device /dev/dri \
  -e OLLAMA_VULKAN=1 \
  -v ollama-data:/data \
  -p 11434:11434 \
  ghcr.io/drmicalet/arch-amd-ollama-vulkan:latest
Deployment en K3s
yaml

apiVersion: apps/v1
kind: Deployment
metadata:
  name: ollama
  namespace: mlai
spec:
  replicas: 1
  selector:
    matchLabels:
      app: ollama
  template:
    metadata:
      labels:
        app: ollama
    spec:
      containers:
      - name: ollama
        image: localhost/mlai/arch-amd-ollama-vulkan:v1
        env:
        - name: OLLAMA_VULKAN
          value: "1"
        - name: OLLAMA_HOST
          value: "0.0.0.0:11434"
        ports:
        - containerPort: 11434
        volumeMounts:
        - name: models
          mountPath: /data
        - name: dri
          mountPath: /dev/dri
        resources:
          limits:
            amd.com/gpu: 1
      volumes:
      - name: models
        persistentVolumeClaim:
          claimName: ollama-models-pvc
      - name: dri
        hostPath:
          path: /dev/dri
Construir desde Containerfile
bash

cd /casa/0dias/20m/ollama-vulkan

# Construir (usar --network=host para DNS)
podman build --network=host -t localhost/mlai/arch-amd-ollama-vulkan:v1 .

# O para GHCR
podman build --network=host -t ghcr.io/drmicalet/arch-amd-ollama-vulkan:latest .
Notas sobre Arch Linux
La imagen base arch-base-privileged incluye:

Usuario builder configurado para usar yay (AUR helper)
Para instalar paquetes adicionales dentro del contenedor:
bash

sudo -u builder yay -S paquete
Características
Vulkan support para GPUs AMD
Basado en Arch Linux (arch-base-privileged)
Ollama instalado desde script oficial
Usuario builder disponible para AUR
Tamaño: ~10 GB
Autor
Drmicalet

Licencia
GPL-3.0
