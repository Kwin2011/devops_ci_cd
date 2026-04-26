#!/bin/bash
set -e

# Check if Docker is already installed.
# If the docker command is missing, update package lists and install Docker.
if ! command -v docker >/dev/null 2>&1; then
    sudo apt update
    sudo apt install -y docker.io
fi

# Check if Docker Compose is available.
# If not, download the Compose plugin manually into Docker’s plugin directory
# and grant it execution permissions.
if ! docker compose version >/dev/null 2>&1; then
    sudo mkdir -p /usr/lib/docker/cli-plugins
    sudo curl -SL https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64 \
    -o /usr/lib/docker/cli-plugins/docker-compose
    sudo chmod +x /usr/lib/docker/cli-plugins/docker-compose
fi

# Check if Python 3 is installed.
# If missing, install it.
if ! command -v python3 >/dev/null 2>&1; then
    sudo apt update
    sudo apt install -y python3
fi

# Check if the Python package manager pip3 is available.
# It is required for installing Django and other Python libraries.
if ! command -v pip3 >/dev/null 2>&1; then
    sudo apt update
    sudo apt install -y python3-pip
fi

# Check if the python3-venv package is installed.
# It is required for creating a Python virtual environment,
# so that Django is not installed directly into the system Python.
if ! dpkg -s python3-venv >/dev/null 2>&1; then
    sudo apt update
    sudo apt install -y python3-venv
fi

# Enable and start Docker as a system service:
# enable — to start Docker automatically after system reboot
# start — to launch Docker immediately
sudo systemctl enable docker
sudo systemctl start docker

# Check if the venv directory already exists.
# If not, create a Python virtual environment.
# This ensures Django is installed in isolation without affecting the system.
if [ ! -d "venv" ]; then
    python3 -m venv venv
fi

# Activate the virtual environment.
# After activation, python and pip commands operate inside the venv.
source venv/bin/activate

# Check if Django is installed inside this virtual environment.
# If not, upgrade pip and install Django.
if ! python -m django --version >/dev/null 2>&1; then
    pip install --upgrade pip
    pip install django
fi

# Display the versions of installed tools
# to verify everything was set up successfully.
docker --version
docker compose version
python3 --version
python -m django --version