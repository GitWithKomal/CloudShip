
from fastapi import FastAPI

app = FastAPI(
    title="CloudShip API",
    description="A cloud deployment and DevOps demonstration application",
    version="1.0.0"
)


@app.get("/")
def root():
    return {
        "application": "CloudShip",
        "message": "CloudShip API is running"
    }


@app.get("/health")
def health_check():
    return {
        "status": "healthy"
    }


@app.get("/api/v1/status")
def application_status():
    return {
        "application": "CloudShip",
        "version": "1.0.0",
        "status": "running"
    }
