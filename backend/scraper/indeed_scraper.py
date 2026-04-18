from backend.app.database import SessionLocal
from backend.app.models import Job

def seed_jobs():
    db = SessionLocal()
    # High-quality test data tailored for CST students
    data = [
        ("Junior Java Developer", "SAP", "Vancouver", "Looking for someone with Java, SQL, and Git skills."),
        ("React Frontend Intern", "Hootsuite", "Vancouver", "Must know React, JavaScript, and Tailwind CSS."),
        ("Python Backend Dev", "Amazon", "Vancouver", "Requires Python, FastAPI, and PostgreSQL knowledge."),
        ("C++ Software Engineer", "EA Sports", "Burnaby", "C++, Linux, and Data Structures are required."),
        ("Full Stack Developer", "Microsoft", "Vancouver", "Building APIs with Node.js and React frontend."),
        ("Database Administrator", "Telus", "Vancouver", "Heavy focus on SQL, Database Normalization, and Security.")
    ]

    for title, company, loc, desc in data:
        # Add 10 copies of each to quickly hit 60 jobs
        for i in range(10):
            new_job = Job(title=f"{title} #{i}", company=company, location=loc, description=desc)
            db.add(new_job)

    db.commit()
    db.close()
    print("🚀 Successfully injected 60 high-quality jobs into jobs_db!")

if __name__ == "__main__":
    seed_jobs()
