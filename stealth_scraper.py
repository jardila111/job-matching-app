import time
from playwright.sync_api import sync_playwright
from playwright_stealth import stealth_sync # Using the explicit sync function
from backend.app.database import SessionLocal
from backend.app.models import Job

def run_stealth_scraper():
    # Initialize the database session
    db = SessionLocal()
    
    with sync_playwright() as p:
        # Launch Chromium. headless=False lets you see if a Captcha pops up!
        browser = p.chromium.launch(headless=False)
        
        # Mimic a standard Windows user to look less suspicious
        context = browser.new_context(
            user_agent="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Safari/537.36"
        )
        page = context.new_page()
        
        # Apply the stealth handshake
        stealth_sync(page)

        print("🌐 Navigating to Indeed Vancouver...")
        page.goto("https://ca.indeed.com/jobs?q=Software+Developer&l=Vancouver%2C+BC")

        # Wait up to 15 seconds for the job cards to load
        try:
            page.wait_for_selector('.job_seen_beacon', timeout=15000)
            print("🔍 Job cards found! Starting extraction...")
        except Exception as e:
            print("❌ Timeout or Blocked: Indeed is hiding the jobs. Check the browser window for a Captcha!")
            browser.close()
            return

        # Scrape the top 5 results to avoid triggering an alarm
        job_cards = page.query_selector_all('.job_seen_beacon')[:5]
        
        added_count = 0
        for card in job_cards:
            try:
                title = card.query_selector('h2.jobTitle').inner_text()
                company = card.query_selector('[data-testid="company-name"]').inner_text()
                
                # Check for description or use a generic one if inaccessible
                description = f"Real-world opportunity for a {title} at {company} in Vancouver."

                # Create the Job object
                new_job = Job(
                    title=title,
                    company=company,
                    location="Vancouver, BC",
                    description=description
                )
                db.add(new_job)
                added_count += 1
                print(f"✅ Extracted: {title} @ {company}")
            except Exception as inner_e:
                print(f"⚠️ Skipped a card: {inner_e}")

        # Commit all jobs to PostgreSQL
        db.commit()
        db.close()
        
        print(f"🚀 MISSION COMPLETE: {added_count} real Indeed jobs added to your database!")
        time.sleep(2) # Brief pause so you can see the result
        browser.close()

if __name__ == "__main__":
    run_stealth_scraper()
