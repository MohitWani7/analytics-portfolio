-- Query 1
SELECT COUNT(*) AS num_games, MIN(season) AS first_season, MAX(season) AS last_season FROM nba.games;

-- Query 2
SELECT AVG(pts_home) AS avg_pts_home, AVG(pts_away) AS avg_pts_away, AVG(home_team_win) AS home_win_rate FROM nba.games;

-- Query 3
SELECT season, AVG(pts_home) AS avg_pts_home, AVG(pts_away) AS avg_pts_away, AVG(home_team_win) AS home_win_rate FROM nba.games GROUP BY season ORDER BY season;

-- Query 4
SELECT season, AVG(pts_home) AS avg_pts_home, AVG(pts_away) AS avg_pts_away, AVG(home_team_win) AS home_win_rate, AVG(pct_3p_home) AS avg_3p_home, AVG(pct_3p_away) AS avg_3p_away FROM nba.games GROUP BY season ORDER BY season;

-- Query 5
SELECT team_home, season, AVG(home_team_win) AS home_win_rate, AVG(pct_3p_home) AS avg_3p_home FROM nba.games GROUP BY team_home, season;

-- Query 6
SELECT team_home, season, AVG(home_team_win) AS home_win_rate, AVG(pct_3p_home) AS avg_3p_home FROM nba.games WHERE season >= '2018' GROUP BY team_home, season;

-- Query 7
SELECT team_home, season, AVG(home_team_win) AS home_win_rate, AVG(pct_3p_home) AS avg_3p_home FROM nba.games WHERE season >= '2018' GROUP BY team_home, season HAVING AVG(pct_3p_home) >= 0.37;

-- Query 8
SELECT team_home, season, AVG(home_team_win) AS home_win_rate, AVG(pct_3p_home) AS avg_3p_home FROM nba.games WHERE season >= '2018' GROUP BY team_home, season HAVING AVG(pct_3p_home) >= 0.37 AND AVG(home_team_win) < 0.5;

-- Query 9
SELECT team_home, season, AVG(home_team_win) AS home_win_rate, AVG(pct_3p_home) AS avg_3p_home FROM nba.games WHERE season >= '2018' GROUP BY team_home, season HAVING AVG(pct_3p_home) <= 0.34 AND AVG(home_team_win) < 0.5;

-- Query 10
SELECT team_home, season, AVG(pts_home) AS avg_pts_home, AVG(pct_3p_home) AS avg_3p_home, SUM(home_team_win) AS home_wins FROM nba.games GROUP BY team_home, season;

-- Query 11
SELECT team_away, season, AVG(pts_away) AS avg_pts_away, AVG(pct_3p_away) AS avg_3p_away, COUNT(*) - SUM(home_team_win) AS away_wins FROM nba.games GROUP BY team_away, season;
