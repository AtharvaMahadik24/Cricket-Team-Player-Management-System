CREATE DATABASE CricketDB;

 USE CricketDB;
 
 CREATE TABLE Teams (
    TeamID INT PRIMARY KEY,
    TeamName VARCHAR(50),
    City VARCHAR(50),
    Captain VARCHAR(50)
);


INSERT INTO Teams VALUES
(1, 'Mumbai Indians', 'Mumbai', 'Rohit Sharma'),
(2, 'Chennai Super Kings', 'Chennai', 'Ruturaj Gaikwad'),
(3, 'Royal Challengers Bengaluru', 'Bengaluru', 'Rajat Patidar'),
(4, 'Kolkata Knight Riders', 'Kolkata', 'Ajinkya Rahane'),
(5, 'Rajasthan Royals', 'Jaipur', 'Sanju Samson'),
(6, 'Sunrisers Hyderabad', 'Hyderabad', 'Pat Cummins');


CREATE TABLE Players (
    PlayerID INT PRIMARY KEY,
    PlayerName VARCHAR(50),
    Age INT,
    Role VARCHAR(30),
    TeamID INT,
    Runs INT,
    Wickets INT
    
);

INSERT INTO Players VALUES
(101, 'Rohit Sharma', 39, 'Batsman', 1, 6500, 0),
(102, 'Hardik Pandya', 33, 'All Rounder', 1, 2500, 60),
(103, 'MS Dhoni', 45, 'Wicket Keeper', 2, 5200, 0),
(104, 'Ruturaj Gaikwad', 29, 'Batsman', 2, 2500, 0),
(105, 'Virat Kohli', 38, 'Batsman', 3, 8500, 0),
(106, 'Rajat Patidar', 33, 'Batsman', 3, 1200, 0),
(107, 'Andre Russell', 38, 'All Rounder', 4, 2500, 100),
(108, 'Sunil Narine', 38, 'All Rounder', 4, 1100, 180),
(109, 'Sanju Samson', 32, 'Wicket Keeper', 5, 4500, 0),
(110, 'Yuzvendra Chahal', 36, 'Bowler', 5, 100, 200),
(111, 'Pat Cummins', 33, 'Bowler', 6, 500, 80),
(112, 'Travis Head', 32, 'Batsman', 6, 1800, 0);

CREATE TABLE Matches (
    MatchID INT PRIMARY KEY,
    Team1 VARCHAR(50),
    Team2 VARCHAR(50),
    Venue VARCHAR(100),
    MatchDate DATE,
    Winner VARCHAR(50)
);

INSERT INTO Matches VALUES
(1, 'Mumbai Indians', 'Chennai Super Kings', 'Wankhede', '2026-04-10', 'Mumbai Indians'),
(2, 'RCB', 'KKR', 'Bengaluru', '2026-04-12', 'KKR'),
(3, 'Rajasthan Royals', 'SRH', 'Jaipur', '2026-04-15', 'SRH'),
(4, 'Mumbai Indians', 'RCB', 'Mumbai', '2026-04-18', 'RCB'),
(5, 'CSK', 'KKR', 'Chennai', '2026-04-20', 'CSK');

CREATE TABLE Coaches (
    CoachID INT PRIMARY KEY,
    CoachName VARCHAR(50),
    Experience INT,
    Country VARCHAR(50),
    TeamID INT
);

INSERT INTO Coaches VALUES
(1, 'Mahela Jayawardene', 15, 'Sri Lanka', 1),
(2, 'Stephen Fleming', 20, 'New Zealand', 2),
(3, 'Andy Flower', 18, 'Zimbabwe', 3),
(4, 'Chandrakant Pandit', 12, 'India', 4),
(5, 'Rahul Dravid', 16, 'India', 5),
(6, 'Daniel Vettori', 14, 'New Zealand', 6);

CREATE TABLE Stadiums (
    StadiumID INT PRIMARY KEY,
    StadiumName VARCHAR(100),
    City VARCHAR(50),
    Capacity INT,
    TeamID INT
);

INSERT INTO Stadiums VALUES
(1, 'Wankhede Stadium', 'Mumbai', 33000, 1),
(2, 'M. A. Chidambaram Stadium', 'Chennai', 50000, 2),
(3, 'M. Chinnaswamy Stadium', 'Bengaluru', 40000, 3),
(4, 'Eden Gardens', 'Kolkata', 68000, 4),
(5, 'Sawai Mansingh Stadium', 'Jaipur', 30000, 5),
(6, 'Rajiv Gandhi Stadium', 'Hyderabad', 55000, 6);

USE CricketDB;

ALTER TABLE Matches
ADD Team1ID INT,
ADD Team2ID INT,
ADD WinnerTeamID INT;
select * from teams;

ALTER TABLE Matches
ADD CONSTRAINT fk_team1
FOREIGN KEY (Team1ID)
REFERENCES Teams(TeamID);

ALTER TABLE Matches
ADD CONSTRAINT fk_team2
FOREIGN KEY (Team2ID)
REFERENCES Teams(TeamID);

ALTER TABLE Matches
ADD CONSTRAINT fk_winner
FOREIGN KEY (WinnerTeamID)
REFERENCES Teams(TeamID);

UPDATE Matches
SET Team1ID = 1,
    Team2ID = 2,
    WinnerTeamID = 1
WHERE MatchID = 1;

UPDATE Matches
SET Team1ID = 3,
    Team2ID = 4,
    WinnerTeamID = 4
WHERE MatchID = 2;

select * from players;

select * from matches;

select * from coaches;

select * from stadiums;

alter table players add constraint fk_teams
foreign key (teamid) references teams(teamid);

alter table coaches add constraint fk_teams
foreign key (teamid) references teams(teamid);

alter table stadiums add constraint fk_team_stad
foreign key (teamid) references teams(teamid);