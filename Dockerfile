FROM python:3.10-slim

WORKDIR /app
COPY . .

# Install dependencies
RUN pip install --upgrade pip && pip install -r requirements.txt

# Collect static files (optional for dev)
RUN python manage.py collectstatic --noinput || true

EXPOSE 8000

# CMD runs at runtime — migrations must be done here
CMD ["sh", "-c", "\
    python manage.py migrate && \
    python manage.py makemigrations skus && \
    python manage.py migrate && \
    python manage.py runserver 0.0.0.0:8000 --noreload"]
