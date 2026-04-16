from fastapi import FastAPI
import os

app = FastAPI(title="Job Matcher API")

@app.get("/health")
def health_check():
    return {"status": "online", "environment": "Ubuntu"}
