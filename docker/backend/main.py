import os
from fastapi import FastAPI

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
