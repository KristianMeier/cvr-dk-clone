FROM python:3.9-slim

WORKDIR /app

COPY . /app

RUN pip install --no-cache-dir Flask==2.0.2 Flask-CORS==3.0.10

EXPOSE 4001

CMD ["python", "app.py"]
