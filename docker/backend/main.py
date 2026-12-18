import os
from fastapi import FastAPI
from prometheus_fastapi_instrumentator import Instrumentator

app = FastAPI(title="GitOps EKS Backend")

@app.get("/")
def root():
    return {
        "application": "gitops-eks-platform",
        "component": "backend",
        "status": "running"
    }

@app.get("/health")
def health():
    return {"status": "healthy"}

@app.get("/api/info")
def info():
    return {
        "message": "Backend API is running on Amazon EKS",
        "environment": os.getenv("APP_ENV", "development")
    }

# Expose Prometheus metrics at /metrics for the ServiceMonitor.
Instrumentator().instrument(app).expose(app, endpoint="/metrics", include_in_schema=False)
