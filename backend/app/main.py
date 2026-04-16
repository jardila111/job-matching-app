from fastapi import FastAPI, UploadFile, File
from fastapi.middleware.cors import CORSMiddleware # <--- 1. Import this
from .database import engine
from . import models
from .utils.matcher import calculate_matches

models.Base.metadata.create_all(bind=engine)

app = FastAPI(title="Job Matcher API")

# 2. Add this middleware block
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173"], # Allow your React app
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/health")
def health_check():
    return {"status": "online"}

@app.post("/match")
async def get_job_matches(file: UploadFile = File(...)):
    content = await file.read()
    resume_text = content.decode("utf-8")
    results = calculate_matches(resume_text)
    return {"matches": results}
