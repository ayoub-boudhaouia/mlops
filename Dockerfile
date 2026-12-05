# 1. Image de base : un Linux minimal avec Python 3.11
FROM python:3.11-slim

LABEL org.opencontainers.image.source="https://github.com/ayoub-boudhaouia/mlops"

# 2. Dossier de travail dans l'image
WORKDIR /app

# 3. Copier d'abord la liste des bibliothèques, puis les installer (couche en cache)
COPY requirements.txt .
RUN pip install -r requirements.txt

# 4. Copier ensuite le code et le modèle
COPY app.py .
COPY model/ model/

# 5. Valeur par défaut : charger le modèle depuis le dossier model
ENV MODEL_URI=model

# 6. Documenter le port utilisé par l'API
EXPOSE 8000

# 7. Commande de démarrage (0.0.0.0 : joignable depuis l'extérieur du conteneur)
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]