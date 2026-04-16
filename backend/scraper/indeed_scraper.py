import sys
import os
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from bs4 import BeautifulSoup
import time

# 1. This part tells the scraper how to find the 'app' folder
sys.path.append(os.path.join(os.path.dirname(__file__), '..'))
from app.database import SessionLocal
from app.models import Job

def scrape_and_save():
    # Setup Chrome
    chrome_options = Options()
    chrome_options.add_argument("--headless")
    chrome_options.add_argument("--no-sandbox")
    chrome_options.binary_location = "/usr/bin/chromium-browser"
    chrome_options.add_argument("user-agent=Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36")
    
    driver = webdriver.Chrome(options=chrome_options)
    db = SessionLocal() # Open a database connection
    
    try:
        url = "https://www.indeed.com/jobs?q=Software+Engineer&l=Vancouver"
        driver.get(url)
        time.sleep(5)
        
        soup = BeautifulSoup(driver.page_source, 'html.parser')
        job_cards = soup.find_all('div', class_='job_seen_beacon')
        
        new_jobs_count = 0
        for card in job_cards:
            title = card.find('h2', class_='jobTitle').text.strip() if card.find('h2', class_='jobTitle') else "N/A"
            company = card.find('span', {'data-testid': 'company-name'}).text.strip() if card.find('span', {'data-testid': 'company-name'}) else "N/A"
            link_tag = card.find('a', class_='jcs-JobTitle')
            link = "https://www.indeed.com" + link_tag['href'] if link_tag else None

            if link:
                # 2. Check if the job is already in the database
                exists = db.query(Job).filter(Job.link == link).first()
                if not exists:
                    # 3. Create a new Job object
                    new_job = Job(title=title, company=company, link=link, location="Vancouver")
                    db.add(new_job)
                    new_jobs_count += 1

        db.commit() # Save everything to Postgres
        print(f"Success! Saved {new_jobs_count} new jobs to the database.")

    except Exception as e:
        print(f"Error: {e}")
        db.rollback()
    finally:
        db.close()
        driver.quit()

if __name__ == "__main__":
    scrape_and_save()
