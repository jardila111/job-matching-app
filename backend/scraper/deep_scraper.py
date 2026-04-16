import sys
import os
import time
import random # To simulate human behavior
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from bs4 import BeautifulSoup

sys.path.append(os.path.join(os.path.dirname(__file__), '..'))
from app.database import SessionLocal
from app.models import Job

def enrich_job_descriptions():
    options = Options()
    options.add_argument("--headless")
    options.add_argument("--no-sandbox")
    options.add_argument("--window-size=1920,1080") # Set a realistic screen size
    options.binary_location = "/usr/bin/chromium-browser"
    options.add_argument("user-agent=Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Safari/537.36")
    
    driver = webdriver.Chrome(options=options)
    db = SessionLocal()

    try:
        jobs_to_update = db.query(Job).filter(Job.description == None).all()
        print(f"Found {len(jobs_to_update)} jobs to enrich.")

        for job in jobs_to_update:
            print(f"Visiting: {job.title} at {job.company}...")
            driver.get(job.link)
            
            # 1. Randomize wait time to look more human (3 to 7 seconds)
            time.sleep(random.uniform(3, 7)) 
            
            soup = BeautifulSoup(driver.page_source, 'html.parser')
            
            # 2. Try multiple common Indeed selectors for descriptions
            desc_content = None
            selectors = [
                ('div', {'id': 'jobDescriptionText'}),
                ('div', {'class': 'jobsearch-jobDescriptionText'}),
                ('div', {'id': 'jobDetailsSection'}),
                ('div', {'class': 'jobsearch-JobComponent-description'})
            ]

            for tag, attr in selectors:
                found = soup.find(tag, attr)
                if found:
                    desc_content = found.get_text(separator="\n").strip()
                    break

            if desc_content:
                job.description = desc_content
                print(f"✅ Saved {len(desc_content)} characters.")
                db.commit()
            else:
                # If we fail, Indeed might be showing a CAPTCHA. Let's log it.
                print("❌ Layout not found. Might be a CAPTCHA or external site.")

            # 3. Add a "cooldown" wait between jobs
            time.sleep(random.uniform(2, 4))

    except Exception as e:
        print(f"Error: {e}")
        db.rollback()
    finally:
        driver.quit()
        db.close()

if __name__ == "__main__":
    enrich_job_descriptions()
