from backend.app.database import SessionLocal
from backend.app.models import Job

def seed_jobs():
    db = SessionLocal()
    # Tailored tech data for a CST student's demo
    data = [
        ("Junior Java Developer", "SAP", "Vancouver", "Focus on Java, SQL, and Git."),
        ("React Frontend Intern", "Hootsuite", "Vancouver", "Requires React, JavaScript, and Tailwind."),
        ("Python Backend Dev", "Amazon", "Vancouver", "FastAPI, PostgreSQL, and Python logic."),
        ("C++ Software Engineer", "EA Sports", "Burnaby", "C++, Linux, and Data Structures."),
        ("Full Stack Developer", "Microsoft", "Vancouver", "Node.js and React frontend."),
        ("Database Admin", "Telus", "Vancouver", "SQL Server and Normalization focus.")
    ]

    print("🌱 Planting 60 jobs in the database...")
    for title, company, loc, desc in data:
        for i in range(10):  # Create 10 variants of each
            new_job = Job(
                title=f"{title} #{i+1}", 
                company=company, 
                location=loc, 
                description=desc
            )
            db.add(new_job)
    
    db.commit()
    db.close()
    print("🚀 DONE! 60 jobs are now ready for matching.")

if __name__ == "__main__":
    seed_jobs()
