-- Selects First Name, Last Name, ID, wikiID for HOF player list
SELECT
    CONCAT(p.namefirst, ' ', p.namelast) AS player_name,
    p.playerID,
    LEFT(p.bbrefid, 1) || '/' || p.bbrefid AS wikidata_bbref
FROM people AS p
WHERE EXISTS (
    SELECT 1
    FROM HallOfFame AS hof
    WHERE p.playerID = hof.playerID
        AND hof.inducted='Y'
        AND hof.category = 'Player'
        );