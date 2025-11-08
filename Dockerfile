FROM python:3.10-slim

WORKDIR /app

# Copier requirements.txt séparément
COPY app/requirements.txt /app/

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Copier le reste de l'application
COPY app/ /app/

EXPOSE 5000

CMD ["python", "app.py"]

