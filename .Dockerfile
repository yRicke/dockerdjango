FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Gera os arquivos estáticos para o WhiteNoise servir
RUN python manage.py collectstatic --noinput

EXPOSE 8000

CMD ["python", "-m", "waitress", "--listen=0.0.0.0:8000", "setup.wsgi:application"]