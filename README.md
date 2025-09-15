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

## Before running

```bash
chmod +x ./start.sh
```

```bash
chmod +x ./stop.sh
```

### Check Images
Each microservice should have created its own image using setup.sh, you need to check readme.md section docker

## Start containers

```bash
./start.sh
```

## Kill containers

```bash
./stop.sh
```
