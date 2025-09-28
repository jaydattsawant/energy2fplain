
-- Energy Club database dump (prototype, plain-text passwords)
CREATE DATABASE IF NOT EXISTS energyclub CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE energyclub;

DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS pages;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS quiz;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  userid VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('student','club','council','backup') NOT NULL DEFAULT 'student',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE pages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  page_name VARCHAR(100) UNIQUE,
  content TEXT,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE events (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255),
  description TEXT,
  event_date DATE,
  image VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE quiz (
  id INT AUTO_INCREMENT PRIMARY KEY,
  question TEXT,
  optionA VARCHAR(255),
  optionB VARCHAR(255),
  optionC VARCHAR(255),
  optionD VARCHAR(255),
  correct CHAR(1),
  link VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO pages (page_name, content) VALUES
('home','<h2>Welcome to The Energy Club</h2><p>This is a sample Home content. Login as Council to edit.</p>'),
('about','<h2>About The Energy Club</h2><p>The Energy Club promotes sustainable energy projects.</p>'),
('join','<h2>Join The Energy Club</h2><p>Use the Join page to request membership. Council will approve.</p>');

INSERT INTO events (title,description,event_date,image) VALUES
('Solar Workshop','Hands-on solar panel workshop','2025-10-15','assets/solar.jpg'),
('Wind Turbine Demo','Small wind turbine demo at campus','2025-11-05','assets/wind.jpg');

INSERT INTO quiz (question,optionA,optionB,optionC,optionD,correct,link) VALUES
('Which is a renewable energy source?','Coal','Wind','Oil','Natural Gas','B',''),
('What does PV stand for in solar PV?','Power Voltage','Photo Voltage','Photovoltaic','Power Vehicle','C','');

INSERT INTO users (name,email,userid,password,role) VALUES ('Alice Backup','alice.backup@example.com','aliceb','backup123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Bob Backup','bob.backup@example.com','bobb','backup123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Carol Backup','carol.backup@example.com','carolb','backup123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Dave Backup','dave.backup@example.com','daveb','backup123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Eve Council','eve.council@example.com','evec','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Frank Council','frank.council@example.com','frankc','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 1','council1@example.com','council1','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 2','council2@example.com','council2','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 3','council3@example.com','council3','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 4','council4@example.com','council4','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 5','council5@example.com','council5','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 6','council6@example.com','council6','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 7','council7@example.com','council7','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 8','council8@example.com','council8','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Gina Club','gina.club@example.com','ginac','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Hank Club','hank.club@example.com','hankc','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Ivy Club','ivy.club@example.com','ivyc','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Jack Club','jack.club@example.com','jackc','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Kara Club','kara.club@example.com','karac','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 1','club1@example.com','club1','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 2','club2@example.com','club2','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 3','club3@example.com','club3','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 4','club4@example.com','club4','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 5','club5@example.com','club5','club123','club');
-- Insert users (explicit roles)
INSERT INTO users (name,email,userid,password,role) VALUES ('Alice Backup','alice.backup@example.com','aliceb','backup123','backup');
INSERT INTO users (name,email,userid,password,role) VALUES ('Bob Backup','bob.backup@example.com','bobb','backup123','backup');
INSERT INTO users (name,email,userid,password,role) VALUES ('Carol Backup','carol.backup@example.com','carolb','backup123','backup');
INSERT INTO users (name,email,userid,password,role) VALUES ('Dave Backup','dave.backup@example.com','daveb','backup123','backup');
INSERT INTO users (name,email,userid,password,role) VALUES ('Eve Council','eve.council@example.com','evec','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Frank Council','frank.council@example.com','frankc','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 1','council1@example.com','council1','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 2','council2@example.com','council2','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 3','council3@example.com','council3','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 4','council4@example.com','council4','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 5','council5@example.com','council5','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 6','council6@example.com','council6','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 7','council7@example.com','council7','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Council 8','council8@example.com','council8','council123','council');
INSERT INTO users (name,email,userid,password,role) VALUES ('Gina Club','gina.club@example.com','ginac','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Hank Club','hank.club@example.com','hankc','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Ivy Club','ivy.club@example.com','ivyc','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Jack Club','jack.club@example.com','jackc','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Kara Club','kara.club@example.com','karac','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 1','club1@example.com','club1','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 2','club2@example.com','club2','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 3','club3@example.com','club3','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 4','club4@example.com','club4','club123','club');
INSERT INTO users (name,email,userid,password,role) VALUES ('Club 5','club5@example.com','club5','club123','club');
