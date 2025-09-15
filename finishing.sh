#!/bin/bash
set -e  # if fail finish

echo ">>> 1) Killing containers..."
docker-compose -f creditya-service.yml down --remove-orphans

echo ">>> ✅ Containers shut down with successful"