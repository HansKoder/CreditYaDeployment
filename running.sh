#!/bin/bash
set -e  # if fail finish

echo ">>> 1) Running all containers..."
docker-compose -f creditya-service.yml up -d --remove-orphans

echo ">>> ✅ Containers Running"