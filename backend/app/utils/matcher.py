import spacy
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity
from ..database import SessionLocal
from ..models import Job

# Load spaCy once (Singleton) - Disable heavy parts to save RAM
nlp = spacy.load("en_core_web_sm", disable=["parser", "ner"])

TECH_KEYWORDS = [
    "python", "javascript", "react", "sql", "java", "c++", "docker", 
    "aws", "html", "css", "node.js", "postgresql", "git", "api", "fastapi"
]

def extract_keywords(text):
    if not text: return []
    text = text.lower()
    return [skill for skill in TECH_KEYWORDS if skill in text]

def calculate_matches(resume_text):
    db = SessionLocal()
    # 1. Fetch all jobs
    all_jobs = db.query(Job).all()
    
    # 2. CRITICAL FIX: Filter out jobs with NULL/None descriptions
    jobs = [j for j in all_jobs if j.description is not None]
    
    if not jobs:
        db.close()
        return []

    # 3. Preprocessing logic
    def preprocess(text):
        doc = nlp(text.lower())
        return " ".join([token.lemma_ for token in doc if not token.is_stop and token.is_alpha])

    clean_resume = preprocess(resume_text)
    clean_jobs = [preprocess(j.description) for j in jobs]

    # 4. Math Logic
    vectorizer = TfidfVectorizer()
    tfidf_matrix = vectorizer.fit_transform([clean_resume] + clean_jobs)
    similarities = cosine_similarity(tfidf_matrix[0:1], tfidf_matrix[1:]).flatten()

    results = []
    resume_skills = set(extract_keywords(resume_text))

    for i, job in enumerate(jobs):
        job_skills = set(extract_keywords(job.description))
        matched = list(resume_skills.intersection(job_skills))

        results.append({
            "title": job.title,
            "company": job.company,
            "score": round(float(similarities[i]) * 100, 2),
            "matched_skills": matched
        })

    db.close()
    return sorted(results, key=lambda x: x['score'], reverse=True)[:5]
