# Deployment

## Overview
It is responsible for:
- Steps for creating network
- Runnig containers


## Network

Create a network

```bash
docker network create credit_network
```

## Running

```bash
docker-compose -f creditya-service.yml up -d --remove-orphans
```


## Running

```bash
docker-compose -f creditya-service.yml down --remove-orphans
```
