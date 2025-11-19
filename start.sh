#!/bin/bash

echo "Running migrations..."
python manage.py migrate --noinput

echo "Collecting static files..."
python manage.py collectstatic --noinput

echo "Starting Django Web Server..."
gunicorn config.wsgi:application --bind 0.0.0.0:$PORT

chmod +x start.sh