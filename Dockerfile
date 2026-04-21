# Use official Python slim image
FROM python:3.11-slim

WORKDIR /app

# Install dependencies first (layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy app source and templates
COPY app.py .
COPY templates/ templates/

EXPOSE 5000

CMD ["python", "app.py"]