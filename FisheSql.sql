
-- 1. Create database
CREATE DATABASE IF NOT EXISTS esporteventmanager;
USE esporteventmanager;


-- Club : (Nom, Ville, Date de création)
-- 2. Clubs table
CREATE TABLE clubs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    Date_création DATETIME NOT NULL

);

-- Equipe  : (Nom, Jeu, #ClubID)

-- 3. Equipe  table
CREATE TABLE Equipe (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    game VARCHAR(50) NOT NULL,
    club_id INT,
    FOREIGN KEY (club_id) REFERENCES clubs(id)
);
-- Joueur (Player) : (Pseudo, Rôle, Salaire, #EquipeID)
-- 4. Players table
CREATE TABLE players (
    id INT PRIMARY KEY AUTO_INCREMENT,
    Pseudo VARCHAR(50) NOT NULL ,
    role VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) DEFAULT 0,
    team_id INT,
    FOREIGN KEY (team_id) REFERENCES Equipe(id)
);


-- Tournoi (Tournament) : (Titre, Cashprize, Format, Date)
-- 5. Tournaments table
CREATE TABLE tournaments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    cashprize DECIMAL(12,2) DEFAULT 0,
    Date     DATETIME NOT NULL,
    FORMAT    VARCHAR(250)
)

-- Match : (Score_A, Score_B, #EquipeA, #EquipeB, #TournoiID, GagnantID)
-- 6. Matches table
CREATE TABLE matches (
    id INT PRIMARY KEY AUTO_INCREMENT,
    tournament_id INT,
    team1_id INT,
    team2_id INT,
    score_team1 INT DEFAULT 0,
    score_team2 INT DEFAULT 0,
    winner_id INT,
    FOREIGN KEY (tournament_id) REFERENCES tournaments(id),
    FOREIGN KEY (team1_id) REFERENCES Equipe(id),
    FOREIGN KEY (team2_id) REFERENCES Equipe(id),
    FOREIGN KEY (winner_id) REFERENCES Equipe(id)
);



-- Sponsor : (Nom, Contribution Financière, #TournoiID)

-- 7. Sponsors table
CREATE TABLE sponsors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    contribution DECIMAL(12,2) DEFAULT 0,
    tournament_id INT,
    FOREIGN KEY (tournament_id) REFERENCES tournaments(id)
);