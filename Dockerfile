FROM python:3.8-slim

# Mettre à jour les paquets et installer tmate
RUN apt-get update && \
    apt-get install -y tmate && \
    pip install --no-cache-dir jupyterlab

# Créer un répertoire de travail
WORKDIR /app

# Définir la variable d'environnement pour le port
ENV PORT=8080

# Exposer le port
EXPOSE 8080

# Démarrer tmate et JupyterLab en même temps
CMD tmate -F -S /tmp/tmate.sock new-session -d "jupyter lab --ip=0.0.0.0 --port=${PORT} --no-browser --allow-root" && \
    tmate -F -S /tmp/tmate.sock attach
