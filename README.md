# Repo Folder

Simple demo repository with a minimal CI/CD pipeline, a tiny web app, and Docker/Kubernetes artifacts.

![CI](https://github.com/Fermileon/repo-folder/actions/workflows/simple-ci-cd.yml/badge.svg)

## Contents
- .github/workflows/simple-ci-cd.yml — GitHub Actions workflow that runs on pushes to `main`.
- .github/workflow/app — Demo app and deployment artifacts.
  - index.html — Static demo page.
  - docker/Dockerfile — Image build definition.
  - docker/k8s/deployment.yaml — Example Deployment manifest.
  - docker/k8s/service.yaml — Example Service manifest.
  - docker/k8s/scripts/test.sh — Simple test script executed by CI.

## CI/CD
The workflow "Simple CI/CD Pipeline" runs on every push to `main`:
1. Checks out code.
2. Ensures test script is executable (`chmod +x`).
3. Runs tests via `.github/workflow/app/docker/k8s/scripts/test.sh`.
4. Builds a Docker image using `.github/workflow/app/docker/Dockerfile` with build context `.github/workflow/app`.

You can find the workflow at `.github/workflows/simple-ci-cd.yml`.

## Running locally
### Prerequisites
- Git
- Docker (for image builds)
- Optional: kubectl (for applying manifests)

### Clone
```bash
git clone https://github.com/Fermileon/repo-folder.git
cd repo-folder
```

### View the static page
Open `.github/workflow/app/index.html` in your browser.

### Run tests locally
```bash
bash .github/workflow/app/docker/k8s/scripts/test.sh
```

### Build the Docker image
```bash
docker build -t simple-app -f .github/workflow/app/docker/Dockerfile .github/workflow/app
```

### Kubernetes (optional)
Adjust image names/namespaces as needed, then:
```bash
kubectl apply -f .github/workflow/app/docker/k8s/deployment.yaml
kubectl apply -f .github/workflow/app/docker/k8s/service.yaml
```

## Contributing
- Create a feature branch from `main`.
- Commit with clear messages.
- Open a pull request.

## Notes
- GitHub Actions only recognizes workflows under `.github/workflows/`.
- The app and deployment examples are stored under `.github/workflow/` for convenience in this demo; paths in the workflow reference them correctly.
