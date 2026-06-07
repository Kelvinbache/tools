#!/bin/bash

# Descargar la última versión estable
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

# Instalar en el sistema
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Verificar instalación
kubectl version --client

# (Opcional) Autocompletado para bash
echo 'source <(kubectl completion bash)' >> ~/.bashrc
source ~/.bashrc
