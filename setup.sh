#!/bin/bash
python -c """
import sqlite3

schema = '''
CREATE TABLE IF NOT EXISTS Patients (
    PatientID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    DateOfBirth DATE,
    Gender TEXT,
    ContactInformation TEXT
);

CREATE TABLE IF NOT EXISTS Studies (
    StudyID INTEGER PRIMARY KEY,
    StudyName TEXT NOT NULL,
    StartDate DATE,
    EndDate DATE
);

CREATE TABLE IF NOT EXISTS TestResults (
    TestResultID INTEGER PRIMARY KEY,
    PatientID INTEGER,
    StudyID INTEGER,
    TestDate DATE,
    TestType TEXT,
    Result TEXT,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (StudyID) REFERENCES Studies(StudyID)
);
'''

def get_db_connection():
    conn = sqlite3.connect('hepatitis_b_data.db')
    conn.execute('PRAGMA foreign_keys = ON;')
    return conn

def create_tables():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.executescript(schema)
    conn.commit()
    conn.close()

if __name__ == '__main__':
    create_tables()
"""
