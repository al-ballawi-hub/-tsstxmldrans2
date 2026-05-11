CREATE DATABASE IF NOT EXISTS portfolio_db;
USE portfolio_db;

CREATE TABLE IF NOT EXISTS about (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(50),
    linkedin VARCHAR(100),
    location VARCHAR(100),
    bio TEXT
);

CREATE TABLE IF NOT EXISTS education (
    id INT AUTO_INCREMENT PRIMARY KEY,
    degree VARCHAR(255),
    university VARCHAR(255),
    gpa VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS skills (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(100),
    skill_list TEXT
);

CREATE TABLE IF NOT EXISTS projects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    description TEXT
);

CREATE TABLE IF NOT EXISTS messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert Data
INSERT INTO about (name, email, phone, linkedin, location, bio) VALUES 
('Abdullah Majed Al-Balawi', 'a.alballawii@gmail.com', '+966 532 732 045', 'linkedin.com/in/abdullah-al-balawi', 'Hail, Saudi Arabia', 'Ambitious final-year Software Engineering student with proven leadership experience and 1.5+ years in software development. Oracle Ambassador at University of Hail. Passionate about leveraging technology to solve real-world problems and building innovative solutions that make a difference.');

INSERT INTO education (degree, university, gpa) VALUES
('Bachelor of Software Engineering', 'University of Hail (Saudi Arabia)', '3.4 / 4.0');

INSERT INTO skills (category, skill_list) VALUES
('Programming Languages', 'Python, JavaScript, HTML5 & CSS3'),
('Frameworks & Tools', 'React, Vue.js, Node.js, Git, GitHub, Docker'),
('Technical Skills', 'Full Stack Development, Data Analysis, Machine Learning, Database Management'),
('AI & Computer Vision', 'TensorFlow, OpenCV, Puppeteer, MediaPipe');

INSERT INTO projects (title, description) VALUES
('Baseera AI – UI/UX Intelligence Analyzer', 'Developed an AI-powered tool that simulates real user behavior to interact with websites and analyzing UI/UX.'),
('Smart Studio Pro – Air Drawing Presentation Tool', 'Built a browser-based touch-free presentation tool using 21-point hand landmark tracking via MediaPipe.'),
('Deep Fake Face Detection System', 'Developed an intelligent computer vision system for detecting deep fake faces with 96% accuracy.'),
('Interactive Data Analyzer with AI Chatbot', 'Built a web application for automated Excel data analysis featuring an intelligent AI chatbot.'),
('Student Club Management Platform', 'Designed a comprehensive club management system for event organization and member registration.');
