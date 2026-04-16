from sqlalchemy import create_engine
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker
import os
from dotenv import load_dotenv

load_dotenv()

# Get the URL from your .env file
SQLALCHEMY_DATABASE_URL = os.getenv("DATABASE_URL")

# Create the engine that talks to Postgres
engine = create_engine(SQLALCHEMY_DATABASE_URL)

# Create a session factory (to talk to the DB during requests)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

# The base class that our models will inherit from
Base = declarative_base()
