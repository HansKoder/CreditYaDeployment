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
chmod +x ./running.sh
```

### Image was created successful
Each microservice should have created its own image using setup.sh, you need to check readme.md section docker

## Running

```bash
./running.sh
```
