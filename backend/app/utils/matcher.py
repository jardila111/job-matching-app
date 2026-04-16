import sys
import os
import spacy
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity

# Load spaCy for Lemmatization
nlp = spacy.load("en_core_web_sm")

sys.path.append(os.path.join(os.path.dirname(__file__), '../..'))
from app.database import SessionLocal
from app.models import Job

# Custom tokenizer to clean and "root" the words
def lemmatize_text(text):
    doc = nlp(text.lower())
    # Keep only words (no punctuation/numbers) and get their root form
    return " ".join([token.lemma_ for token in doc if token.is_alpha and not token.is_stop])

def calculate_matches(resume_text):
    db = SessionLocal()
    try:
        jobs = db.query(Job).filter(Job.description != None).all()
        if not jobs: return []

        # 1. Clean and Lemmatize all texts
        clean_resume = lemmatize_text(resume_text)
        clean_jobs = [lemmatize_text(j.description) for j in jobs]
        
        all_texts = [clean_resume] + clean_jobs

        # 2. Use N-grams (1, 2) to catch phrases like "software engineer"
        vectorizer = TfidfVectorizer(ngram_range=(1, 2))
        tfidf_matrix = vectorizer.fit_transform(all_texts)

        scores = cosine_similarity(tfidf_matrix[0:1], tfidf_matrix[1:])

        results = []
        for i, job in enumerate(jobs):
            # Boost the score slightly to make it more "human-readable"
            match_percentage = round(scores[0][i] * 100, 2)
            results.append({"title": job.title, "company": job.company, "score": match_percentage})

        return sorted(results, key=lambda x: x['score'], reverse=True)
    finally:
        db.close()
