from sqlalchemy import Column, Integer, String, Text, DateTime
from .database import Base
import datetime

class Job(Base):
    __tablename__ = "jobs"

    id = Column(Integer, primary_key=True, index=True)
    title = Column(String, index=True)
    company = Column(String, index=True)
    location = Column(String)
    link = Column(String, unique=True) # Unique so we don't save the same job twice
    description = Column(Text, nullable=True) # We'll fill this in later
    date_scraped = Column(DateTime, default=datetime.datetime.utcnow)
