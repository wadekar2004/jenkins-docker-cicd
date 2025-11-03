# CI-CD-WebApp

Simple static website packaged in Docker and deployed via Jenkins pipeline.

## What this project does
- Static web app in `app/`
- `Dockerfile` builds an nginx container with the site
- `Jenkinsfile` builds the image and runs container `ci-cd-demo` exposed at `http://localhost:8080`

## Run locally (without Jenkins)
1. Build image:
   ```bash
   docker build -t aditya-ci-cd-webapp:latest .
