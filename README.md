# Docker and Kubernetes practical project

A small, dependency-free HTTP service to practice building a Docker image and
deploying it to Kubernetes. The service returns a JSON welcome message at `/`
and a health response at `/healthz`.

## Run locally

```sh
python3 app.py
```

The service listens on `http://localhost:8080`. Verify it with:

```sh
curl http://localhost:8080/
curl http://localhost:8080/healthz
```

Run the tests with:

```sh
python3 -m unittest discover -s tests
```

## Build and run with Docker

```sh
docker build -t docker-kubernetes-tp:latest .
docker run --rm -p 8080:8080 docker-kubernetes-tp:latest
```

The container listens on port `8080`.

## Deploy to Kubernetes

The manifests create a two-replica Deployment and a ClusterIP Service. Make
the image available to your cluster before applying the manifests. For a local
Minikube cluster:

```sh
docker build -t docker-kubernetes-tp:latest .
minikube image load docker-kubernetes-tp:latest
kubectl apply -f k8s/
kubectl rollout status deployment/docker-kubernetes-tp
```

For another cluster, push the image to a registry and update the Deployment's
`image` field in `k8s/deployment.yaml` to the registry image reference.

Forward the service port to access the application locally:

```sh
kubectl port-forward service/docker-kubernetes-tp 8080:80
```

Then visit `http://localhost:8080/`. Remove the resources with
`kubectl delete -f k8s/`.
