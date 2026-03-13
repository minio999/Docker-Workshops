#!/bin/bash
ENV_NAME="${1:-tutorial}"
PYTHON_VERSION="3.10.13"

echo "Creating conda environment: ${ENV_NAME}"
conda create --name "${ENV_NAME}" python="${PYTHON_VERSION}" -y

echo "Activating conda environment"
conda activate "${ENV_NAME}"

echo "Installing requirements"
pip3 install -r ./requirements.txt

echo "Registering kernel"
ipython kernel install --name "${ENV_NAME}" --user
