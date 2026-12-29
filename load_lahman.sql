-- Creates the initial db for RAG to use
-- Loads the Lahman Baseball Database into Postgres.
--
-- Lahman 2025 release (27 CSVs in data/)
-- Safe to re-run: replaces the 27 tables in the lahman schema
--
-- Run from RAG folder root:
--     psql -d baseball_rag -f load_lahman.sql
--
-- Data: copyright 1996-2025 by SABR, via donation from Sean Lahman.
-- Licensed CC BY-SA 3.0: http://creativecommons.org/licenses/by-sa/3.0/

\set ON_ERROR_STOP on

BEGIN;

CREATE SCHEMA IF NOT EXISTS lahman;
COMMENT ON SCHEMA lahman IS 'Lahman Baseball Database (SABR, CC BY-SA 3.0). Loaded by load_lahman.sql.';

-- AllstarFull.csv
DROP TABLE IF EXISTS lahman.allstarfull;
CREATE TABLE lahman.allstarfull (
    playerid     text,
    yearid       integer,
    gamenum      integer,
    gameid       text,
    teamid       text,
    lgid         text,
    gp           integer,
    startingpos  text
);
\copy lahman.allstarfull FROM 'data/AllstarFull.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Appearances.csv
DROP TABLE IF EXISTS lahman.appearances;
CREATE TABLE lahman.appearances (
    yearid     integer,
    teamid     text,
    lgid       text,
    playerid   text,
    g_all      integer,
    gs         integer,
    g_batting  integer,
    g_defense  integer,
    g_p        integer,
    g_c        integer,
    g_1b       integer,
    g_2b       integer,
    g_3b       integer,
    g_ss       integer,
    g_lf       integer,
    g_cf       integer,
    g_rf       integer,
    g_of       integer,
    g_dh       integer,
    g_ph       integer,
    g_pr       integer
);
\copy lahman.appearances FROM 'data/Appearances.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- AwardsManagers.csv
DROP TABLE IF EXISTS lahman.awardsmanagers;
CREATE TABLE lahman.awardsmanagers (
    playerid  text,
    awardid   text,
    yearid    integer,
    lgid      text,
    tie       text,
    notes     text
);
\copy lahman.awardsmanagers FROM 'data/AwardsManagers.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- AwardsPlayers.csv
DROP TABLE IF EXISTS lahman.awardsplayers;
CREATE TABLE lahman.awardsplayers (
    playerid  text,
    awardid   text,
    yearid    integer,
    lgid      text,
    tie       text,
    notes     text
);
\copy lahman.awardsplayers FROM 'data/AwardsPlayers.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- AwardsShareManagers.csv
DROP TABLE IF EXISTS lahman.awardssharemanagers;
CREATE TABLE lahman.awardssharemanagers (
    awardid     text,
    yearid      integer,
    lgid        text,
    playerid    text,
    pointswon   integer,
    pointsmax   integer,
    votesfirst  integer
);
\copy lahman.awardssharemanagers FROM 'data/AwardsShareManagers.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- AwardsSharePlayers.csv
DROP TABLE IF EXISTS lahman.awardsshareplayers;
CREATE TABLE lahman.awardsshareplayers (
    awardid     text,
    yearid      integer,
    lgid        text,
    playerid    text,
    pointswon   integer,
    pointsmax   integer,
    votesfirst  integer
);
\copy lahman.awardsshareplayers FROM 'data/AwardsSharePlayers.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Batting.csv
DROP TABLE IF EXISTS lahman.batting;
CREATE TABLE lahman.batting (
    playerid  text,
    yearid    integer,
    stint     integer,
    teamid    text,
    lgid      text,
    g         integer,
    ab        integer,
    r         integer,
    h         integer,
    "2b"      integer,
    "3b"      integer,
    hr        integer,
    rbi       integer,
    sb        integer,
    cs        integer,
    bb        integer,
    so        integer,
    ibb       integer,
    hbp       integer,
    sh        integer,
    sf        integer,
    gidp      integer
);
\copy lahman.batting FROM 'data/Batting.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- BattingPost.csv
DROP TABLE IF EXISTS lahman.battingpost;
CREATE TABLE lahman.battingpost (
    yearid    integer,
    round     text,
    playerid  text,
    teamid    text,
    lgid      text,
    g         integer,
    ab        integer,
    r         integer,
    h         integer,
    "2b"      integer,
    "3b"      integer,
    hr        integer,
    rbi       integer,
    sb        integer,
    cs        integer,
    bb        integer,
    so        integer,
    ibb       integer,
    hbp       integer,
    sh        integer,
    sf        integer,
    gidp      integer
);
\copy lahman.battingpost FROM 'data/BattingPost.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- CollegePlaying.csv
DROP TABLE IF EXISTS lahman.collegeplaying;
CREATE TABLE lahman.collegeplaying (
    playerid  text,
    schoolid  text,
    yearid    integer
);
\copy lahman.collegeplaying FROM 'data/CollegePlaying.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Fielding.csv
DROP TABLE IF EXISTS lahman.fielding;
CREATE TABLE lahman.fielding (
    playerid  text,
    yearid    integer,
    stint     integer,
    teamid    text,
    lgid      text,
    pos       text,
    g         integer,
    gs        integer,
    innouts   integer,
    po        integer,
    a         integer,
    e         integer,
    dp        integer,
    pb        integer,
    wp        integer,
    sb        integer,
    cs        integer,
    zr        integer
);
\copy lahman.fielding FROM 'data/Fielding.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- FieldingOF.csv
DROP TABLE IF EXISTS lahman.fieldingof;
CREATE TABLE lahman.fieldingof (
    playerid  text,
    yearid    integer,
    stint     integer,
    glf       integer,
    gcf       integer,
    grf       integer
);
\copy lahman.fieldingof FROM 'data/FieldingOF.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- FieldingOFsplit.csv
DROP TABLE IF EXISTS lahman.fieldingofsplit;
CREATE TABLE lahman.fieldingofsplit (
    playerid  text,
    yearid    integer,
    stint     integer,
    teamid    text,
    lgid      text,
    pos       text,
    g         integer,
    gs        integer,
    innouts   integer,
    po        integer,
    a         integer,
    e         integer,
    dp        integer,
    pb        integer,
    wp        text,
    sb        integer,
    cs        integer,
    zr        text
);
\copy lahman.fieldingofsplit FROM 'data/FieldingOFsplit.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- FieldingPost.csv
DROP TABLE IF EXISTS lahman.fieldingpost;
CREATE TABLE lahman.fieldingpost (
    playerid  text,
    yearid    integer,
    teamid    text,
    lgid      text,
    round     text,
    pos       text,
    g         integer,
    gs        integer,
    innouts   integer,
    po        integer,
    a         integer,
    e         integer,
    dp        integer,
    tp        integer,
    pb        integer,
    sb        integer,
    cs        integer
);
\copy lahman.fieldingpost FROM 'data/FieldingPost.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- HallOfFame.csv
DROP TABLE IF EXISTS lahman.halloffame;
CREATE TABLE lahman.halloffame (
    playerid     text,
    yearid       integer,
    votedby      text,
    ballots      integer,
    needed       integer,
    votes        integer,
    inducted     text,
    category     text,
    needed_note  text
);
\copy lahman.halloffame FROM 'data/HallOfFame.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- HomeGames.csv
DROP TABLE IF EXISTS lahman.homegames;
CREATE TABLE lahman.homegames (
    yearkey     integer,
    leaguekey   text,
    teamkey     text,
    parkkey     text,
    spanfirst   date,
    spanlast    date,
    games       integer,
    openings    integer,
    attendance  integer
);
\copy lahman.homegames FROM 'data/HomeGames.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Managers.csv
DROP TABLE IF EXISTS lahman.managers;
CREATE TABLE lahman.managers (
    playerid  text,
    yearid    integer,
    teamid    text,
    lgid      text,
    inseason  integer,
    g         integer,
    w         integer,
    l         integer,
    rank      integer,
    plyrmgr   text
);
\copy lahman.managers FROM 'data/Managers.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- ManagersHalf.csv
DROP TABLE IF EXISTS lahman.managershalf;
CREATE TABLE lahman.managershalf (
    playerid  text,
    yearid    integer,
    teamid    text,
    lgid      text,
    inseason  integer,
    half      integer,
    g         integer,
    w         integer,
    l         integer,
    rank      integer
);
\copy lahman.managershalf FROM 'data/ManagersHalf.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Parks.csv
DROP TABLE IF EXISTS lahman.parks;
CREATE TABLE lahman.parks (
    id         integer,
    parkalias  text,
    parkkey    text,
    parkname   text,
    city       text,
    state      text,
    country    text
);
\copy lahman.parks FROM 'data/Parks.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- People.csv
DROP TABLE IF EXISTS lahman.people;
CREATE TABLE lahman.people (
    id            integer,
    playerid      text,
    birthyear     integer,
    birthmonth    integer,
    birthday      integer,
    birthcity     text,
    birthcountry  text,
    birthstate    text,
    deathyear     integer,
    deathmonth    integer,
    deathday      integer,
    deathcountry  text,
    deathstate    text,
    deathcity     text,
    namefirst     text,
    namelast      text,
    namegiven     text,
    weight        integer,
    height        integer,
    bats          text,
    throws        text,
    debut         date,
    bbrefid       text,
    finalgame     date,
    retroid       text
);
\copy lahman.people FROM 'data/People.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Pitching.csv
DROP TABLE IF EXISTS lahman.pitching;
CREATE TABLE lahman.pitching (
    playerid  text,
    yearid    integer,
    stint     integer,
    teamid    text,
    lgid      text,
    w         integer,
    l         integer,
    g         integer,
    gs        integer,
    cg        integer,
    sho       integer,
    sv        integer,
    ipouts    integer,
    h         integer,
    er        integer,
    hr        integer,
    bb        integer,
    so        integer,
    baopp     numeric,
    era       numeric,
    ibb       integer,
    wp        integer,
    hbp       integer,
    bk        integer,
    bfp       integer,
    gf        integer,
    r         integer,
    sh        integer,
    sf        integer,
    gidp      integer
);
\copy lahman.pitching FROM 'data/Pitching.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- PitchingPost.csv
DROP TABLE IF EXISTS lahman.pitchingpost;
CREATE TABLE lahman.pitchingpost (
    playerid  text,
    yearid    integer,
    round     text,
    teamid    text,
    lgid      text,
    w         integer,
    l         integer,
    g         integer,
    gs        integer,
    cg        integer,
    sho       integer,
    sv        integer,
    ipouts    integer,
    h         integer,
    er        integer,
    hr        integer,
    bb        integer,
    so        integer,
    baopp     numeric,
    era       numeric,
    ibb       integer,
    wp        integer,
    hbp       integer,
    bk        integer,
    bfp       integer,
    gf        integer,
    r         integer,
    sh        integer,
    sf        integer,
    gidp      integer
);
\copy lahman.pitchingpost FROM 'data/PitchingPost.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Salaries.csv
DROP TABLE IF EXISTS lahman.salaries;
CREATE TABLE lahman.salaries (
    yearid    integer,
    teamid    text,
    lgid      text,
    playerid  text,
    salary    integer
);
\copy lahman.salaries FROM 'data/Salaries.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Schools.csv
DROP TABLE IF EXISTS lahman.schools;
CREATE TABLE lahman.schools (
    schoolid   text,
    name_full  text,
    city       text,
    state      text,
    country    text
);
\copy lahman.schools FROM 'data/Schools.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- SeriesPost.csv
DROP TABLE IF EXISTS lahman.seriespost;
CREATE TABLE lahman.seriespost (
    yearid        integer,
    round         text,
    teamidwinner  text,
    lgidwinner    text,
    teamidloser   text,
    lgidloser     text,
    wins          integer,
    losses        integer,
    ties          integer
);
\copy lahman.seriespost FROM 'data/SeriesPost.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Teams.csv
DROP TABLE IF EXISTS lahman.teams;
CREATE TABLE lahman.teams (
    yearid          integer,
    lgid            text,
    teamid          text,
    franchid        text,
    divid           text,
    rank            integer,
    g               integer,
    ghome           integer,
    w               integer,
    l               integer,
    divwin          text,
    wcwin           text,
    lgwin           text,
    wswin           text,
    r               integer,
    ab              integer,
    h               integer,
    "2b"            integer,
    "3b"            integer,
    hr              integer,
    bb              integer,
    so              integer,
    sb              integer,
    cs              integer,
    hbp             integer,
    sf              integer,
    ra              integer,
    er              integer,
    era             numeric,
    cg              integer,
    sho             integer,
    sv              integer,
    ipouts          integer,
    ha              integer,
    hra             integer,
    bba             integer,
    soa             integer,
    e               integer,
    dp              integer,
    fp              numeric,
    name            text,
    park            text,
    attendance      integer,
    bpf             integer,
    ppf             integer,
    teamidbr        text,
    teamidlahman45  text,
    teamidretro     text
);
\copy lahman.teams FROM 'data/Teams.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- TeamsFranchises.csv
DROP TABLE IF EXISTS lahman.teamsfranchises;
CREATE TABLE lahman.teamsfranchises (
    franchid    text,
    franchname  text,
    active      text,
    naassoc     text
);
\copy lahman.teamsfranchises FROM 'data/TeamsFranchises.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- TeamsHalf.csv
DROP TABLE IF EXISTS lahman.teamshalf;
CREATE TABLE lahman.teamshalf (
    yearid  integer,
    lgid    text,
    teamid  text,
    half    integer,
    divid   text,
    divwin  text,
    rank    integer,
    g       integer,
    w       integer,
    l       integer
);
\copy lahman.teamshalf FROM 'data/TeamsHalf.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Indexes on the usual join keys
CREATE INDEX ON lahman.allstarfull (playerid);
CREATE INDEX ON lahman.allstarfull (yearid);
CREATE INDEX ON lahman.allstarfull (teamid);
CREATE INDEX ON lahman.appearances (playerid);
CREATE INDEX ON lahman.appearances (yearid);
CREATE INDEX ON lahman.appearances (teamid);
CREATE INDEX ON lahman.awardsmanagers (playerid);
CREATE INDEX ON lahman.awardsmanagers (yearid);
CREATE INDEX ON lahman.awardsplayers (playerid);
CREATE INDEX ON lahman.awardsplayers (yearid);
CREATE INDEX ON lahman.awardssharemanagers (playerid);
CREATE INDEX ON lahman.awardssharemanagers (yearid);
CREATE INDEX ON lahman.awardsshareplayers (playerid);
CREATE INDEX ON lahman.awardsshareplayers (yearid);
CREATE INDEX ON lahman.batting (playerid);
CREATE INDEX ON lahman.batting (yearid);
CREATE INDEX ON lahman.batting (teamid);
CREATE INDEX ON lahman.battingpost (playerid);
CREATE INDEX ON lahman.battingpost (yearid);
CREATE INDEX ON lahman.battingpost (teamid);
CREATE INDEX ON lahman.collegeplaying (playerid);
CREATE INDEX ON lahman.collegeplaying (yearid);
CREATE INDEX ON lahman.fielding (playerid);
CREATE INDEX ON lahman.fielding (yearid);
CREATE INDEX ON lahman.fielding (teamid);
CREATE INDEX ON lahman.fieldingof (playerid);
CREATE INDEX ON lahman.fieldingof (yearid);
CREATE INDEX ON lahman.fieldingofsplit (playerid);
CREATE INDEX ON lahman.fieldingofsplit (yearid);
CREATE INDEX ON lahman.fieldingofsplit (teamid);
CREATE INDEX ON lahman.fieldingpost (playerid);
CREATE INDEX ON lahman.fieldingpost (yearid);
CREATE INDEX ON lahman.fieldingpost (teamid);
CREATE INDEX ON lahman.halloffame (playerid);
CREATE INDEX ON lahman.halloffame (yearid);
CREATE INDEX ON lahman.managers (playerid);
CREATE INDEX ON lahman.managers (yearid);
CREATE INDEX ON lahman.managers (teamid);
CREATE INDEX ON lahman.managershalf (playerid);
CREATE INDEX ON lahman.managershalf (yearid);
CREATE INDEX ON lahman.managershalf (teamid);
CREATE INDEX ON lahman.people (playerid);
CREATE INDEX ON lahman.pitching (playerid);
CREATE INDEX ON lahman.pitching (yearid);
CREATE INDEX ON lahman.pitching (teamid);
CREATE INDEX ON lahman.pitchingpost (playerid);
CREATE INDEX ON lahman.pitchingpost (yearid);
CREATE INDEX ON lahman.pitchingpost (teamid);
CREATE INDEX ON lahman.salaries (playerid);
CREATE INDEX ON lahman.salaries (yearid);
CREATE INDEX ON lahman.salaries (teamid);
CREATE INDEX ON lahman.seriespost (yearid);
CREATE INDEX ON lahman.teams (yearid);
CREATE INDEX ON lahman.teams (teamid);
CREATE INDEX ON lahman.teamshalf (yearid);
CREATE INDEX ON lahman.teamshalf (teamid);

-- Refresh planner statistics for the new tables only
ANALYZE lahman.allstarfull;
ANALYZE lahman.appearances;
ANALYZE lahman.awardsmanagers;
ANALYZE lahman.awardsplayers;
ANALYZE lahman.awardssharemanagers;
ANALYZE lahman.awardsshareplayers;
ANALYZE lahman.batting;
ANALYZE lahman.battingpost;
ANALYZE lahman.collegeplaying;
ANALYZE lahman.fielding;
ANALYZE lahman.fieldingof;
ANALYZE lahman.fieldingofsplit;
ANALYZE lahman.fieldingpost;
ANALYZE lahman.halloffame;
ANALYZE lahman.homegames;
ANALYZE lahman.managers;
ANALYZE lahman.managershalf;
ANALYZE lahman.parks;
ANALYZE lahman.people;
ANALYZE lahman.pitching;
ANALYZE lahman.pitchingpost;
ANALYZE lahman.salaries;
ANALYZE lahman.schools;
ANALYZE lahman.seriespost;
ANALYZE lahman.teams;
ANALYZE lahman.teamsfranchises;
ANALYZE lahman.teamshalf;

COMMIT;

-- Check: every table should show ok = t
SELECT 'allstarfull' AS table_name, 6425 AS expected, count(*) AS loaded, count(*) = 6425 AS ok FROM lahman.allstarfull
UNION ALL
SELECT 'appearances' AS table_name, 128512 AS expected, count(*) AS loaded, count(*) = 128512 AS ok FROM lahman.appearances
UNION ALL
SELECT 'awardsmanagers' AS table_name, 232 AS expected, count(*) AS loaded, count(*) = 232 AS ok FROM lahman.awardsmanagers
UNION ALL
SELECT 'awardsplayers' AS table_name, 12667 AS expected, count(*) AS loaded, count(*) = 12667 AS ok FROM lahman.awardsplayers
UNION ALL
SELECT 'awardssharemanagers' AS table_name, 539 AS expected, count(*) AS loaded, count(*) = 539 AS ok FROM lahman.awardssharemanagers
UNION ALL
SELECT 'awardsshareplayers' AS table_name, 7613 AS expected, count(*) AS loaded, count(*) = 7613 AS ok FROM lahman.awardsshareplayers
UNION ALL
SELECT 'batting' AS table_name, 128598 AS expected, count(*) AS loaded, count(*) = 128598 AS ok FROM lahman.batting
UNION ALL
SELECT 'battingpost' AS table_name, 18687 AS expected, count(*) AS loaded, count(*) = 18687 AS ok FROM lahman.battingpost
UNION ALL
SELECT 'collegeplaying' AS table_name, 17687 AS expected, count(*) AS loaded, count(*) = 17687 AS ok FROM lahman.collegeplaying
UNION ALL
SELECT 'fielding' AS table_name, 174332 AS expected, count(*) AS loaded, count(*) = 174332 AS ok FROM lahman.fielding
UNION ALL
SELECT 'fieldingof' AS table_name, 12028 AS expected, count(*) AS loaded, count(*) = 12028 AS ok FROM lahman.fieldingof
UNION ALL
SELECT 'fieldingofsplit' AS table_name, 45147 AS expected, count(*) AS loaded, count(*) = 45147 AS ok FROM lahman.fieldingofsplit
UNION ALL
SELECT 'fieldingpost' AS table_name, 17934 AS expected, count(*) AS loaded, count(*) = 17934 AS ok FROM lahman.fieldingpost
UNION ALL
SELECT 'halloffame' AS table_name, 6426 AS expected, count(*) AS loaded, count(*) = 6426 AS ok FROM lahman.halloffame
UNION ALL
SELECT 'homegames' AS table_name, 3303 AS expected, count(*) AS loaded, count(*) = 3303 AS ok FROM lahman.homegames
UNION ALL
SELECT 'managers' AS table_name, 4410 AS expected, count(*) AS loaded, count(*) = 4410 AS ok FROM lahman.managers
UNION ALL
SELECT 'managershalf' AS table_name, 93 AS expected, count(*) AS loaded, count(*) = 93 AS ok FROM lahman.managershalf
UNION ALL
SELECT 'parks' AS table_name, 345 AS expected, count(*) AS loaded, count(*) = 345 AS ok FROM lahman.parks
UNION ALL
SELECT 'people' AS table_name, 24270 AS expected, count(*) AS loaded, count(*) = 24270 AS ok FROM lahman.people
UNION ALL
SELECT 'pitching' AS table_name, 57630 AS expected, count(*) AS loaded, count(*) = 57630 AS ok FROM lahman.pitching
UNION ALL
SELECT 'pitchingpost' AS table_name, 7474 AS expected, count(*) AS loaded, count(*) = 7474 AS ok FROM lahman.pitchingpost
UNION ALL
SELECT 'salaries' AS table_name, 26428 AS expected, count(*) AS loaded, count(*) = 26428 AS ok FROM lahman.salaries
UNION ALL
SELECT 'schools' AS table_name, 1287 AS expected, count(*) AS loaded, count(*) = 1287 AS ok FROM lahman.schools
UNION ALL
SELECT 'seriespost' AS table_name, 440 AS expected, count(*) AS loaded, count(*) = 440 AS ok FROM lahman.seriespost
UNION ALL
SELECT 'teams' AS table_name, 3614 AS expected, count(*) AS loaded, count(*) = 3614 AS ok FROM lahman.teams
UNION ALL
SELECT 'teamsfranchises' AS table_name, 203 AS expected, count(*) AS loaded, count(*) = 203 AS ok FROM lahman.teamsfranchises
UNION ALL
SELECT 'teamshalf' AS table_name, 142 AS expected, count(*) AS loaded, count(*) = 142 AS ok FROM lahman.teamshalf
ORDER BY table_name;
