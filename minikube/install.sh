#!/bin/bash

# Agregar tu usuario al grupo docker
sudo usermod -aG docker $USER

# Verificar que se agregó
groups $USER

curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-amd64

sudo install minikube-linux-amd64 /usr/local/bin/minikube && rm minikube-linux-amd64

minikube start
