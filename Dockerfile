FROM python:3.9-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    tesseract-ocr \
    libtesseract-dev \
    libgl1-mesa-glx \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Environment variables
ENV PYTHONUNBUFFERED=1
ENV DJANGO_SETTINGS_MODULE=Automatic_English_Essay_Scoring_Algorithm_Based_On_Ml.settings

# Run collectstatic
RUN python manage.py collectstatic --no-input

# Run migrations (optional, or do it at runtime)
# RUN python manage.py migrate

EXPOSE 10000

CMD ["gunicorn", "--bind", "0.0.0.0:10000", "Automatic_English_Essay_Scoring_Algorithm_Based_On_Ml.wsgi:application"]
