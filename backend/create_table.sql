-- SQL script to create the Feedback table in Supabase
-- Run this in your Supabase SQL Editor

CREATE TABLE feedback (
  id SERIAL PRIMARY KEY,
  studentName VARCHAR(255) NOT NULL,
  courseCode VARCHAR(50) NOT NULL,
  comments TEXT NOT NULL,
  rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Optional: Create an index for better query performance
CREATE INDEX idx_feedback_course_code ON feedback(courseCode);
CREATE INDEX idx_feedback_created_at ON feedback(created_at DESC);
