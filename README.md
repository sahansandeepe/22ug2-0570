# CCS3308 – 22UG2_0570 -Assignment 1

## Deployment Requirements
- I run Docker Container from Docker Desktop (Windows11)
- I used Git Bash for run the webapp
- docker compose 

## Application Description
A Flask web service (/), set/<k)/<v>), get/<k>)).
The homepage counts and displays a running visit counter.

## Network and Volume Details
- Network: `myapp_net` for inter-container communication.
- Volume: myapp mounted in Redis to sustain state: myapp_redis_data mounted at /data.

## Container Configuration
- `web` (Flask): listens on `5000`, env `REDIS_HOST`, `REDIS_PORT`.
- `redis`: accepts on port 6379, using default redis.conf (appendonly on).

## Container List
- `myapp-web`: serves HTTP.
- myapp-redis: key-value store storing to named volume.

## Instructions
```bash
./prepare-app.sh
./start-app.sh   # access http://localhost:5000
./stop-app.sh
./remove-app.sh
```

## Example Workflow
1. `./prepare-app.sh`
2. `./start-app.sh`
3. Visit [http://localhost:5000](http://localhost:5000)
4. Attempts. /set/name/Sahan and /get/name.
5. Stop and restart→ data remains.
6. `./remove-app.sh` → clean everything
