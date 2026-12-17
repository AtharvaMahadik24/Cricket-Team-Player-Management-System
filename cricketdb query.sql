-- 1) Display player names and runs
SELECT PlayerName, Runs FROM Players;

-- 2) Players scoring more than 3000 runs
SELECT * FROM Players WHERE Runs > 3000;

-- 3) Sort players by runs
SELECT * FROM Players ORDER BY Runs DESC;

-- 4) Find unique player roles
SELECT DISTINCT Role FROM Players;

-- 5) Display Players those age is above 35
Select Playername from players where Age >35;

-- 6) Display Players those are only Batsman
Select * from players where Role = "Batsman";

-- 7) Display Players those who are taken wickets
select * from players where Wickets >0;

-- 8) sort players by wickets
select * from players order by Wickets desc;

-- 9) Total runs
SELECT SUM(Runs) FROM Players;

-- 10) Average runs
SELECT AVG(Runs) FROM Players;

-- 11) Maximum runs
SELECT MAX(Runs) FROM Players;

-- 12) Minimum runs
SELECT MIN(Runs) FROM Players;

-- 13)Total number of players
SELECT COUNT(*) FROM Players;

-- 14) Total runs by team
SELECT TeamID, SUM(Runs)
FROM Players
GROUP BY TeamID;

-- 15) Teams having more than 5000 total runs
SELECT TeamID, SUM(Runs)
FROM Players
GROUP BY TeamID
HAVING SUM(Runs) > 5000;

-- 16) Display coach names with their team names
select coachname,teamname from coaches c
inner join teams t
on c.teamid=t.teamid;

-- 17) Find stadiums having capacity greater than 40,000
select * from stadiums
where capacity > 40000;

-- 18) Find the city of each stadium
select stadiumname,city from stadiums;

-- 19) display Players along with their Teams and Coaches
select playername,coachname,teamname from players p 
inner join teams t 
on p.teamid=t.teamid
inner join coaches c 
on c.teamid=t.teamid;

-- 20) Find the player who scored the highest runs

-- 21) Find players whose runs are greater than the average runs
select playername,runs from players
where runs > (
select avg(runs) from players);
 
 
 -- 22) Find teams that have not won any matches 
 select teamname from teams
 where teamname not in(
 select distinct winner 
 from matches);
 
 -- 23) Display the average runs of all players rounded to 2 decimal places
 select round(avg(runs)) as avg_runs
 from players;
 
 -- 24) Display coach names with their country and team name
 select coachname,teamname,country from coaches c
 inner join teams t
 on t.teamid=c.teamid;
 
 -- 25) create view to display playername,wickets ,runs,teamid
create view PlayerDetails as
select
    PlayerName,
    Runs,
    Wickets,
    TeamID
from Players;
 
 select * from playerdetails;
 
 
 
