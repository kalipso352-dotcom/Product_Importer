#!/bin/bash

echo "Starting Celery Worker..."
celery -A config worker --loglevel=info --pool=solo

chmod +x worker.sh
