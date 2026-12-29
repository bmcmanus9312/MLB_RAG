SQL_RULES = """Rules:
- The data covers MLB seasons 1871 through 2025, except: salaries 1985-2016 only, All-Star games from 1933, postseason series from 1884, Hall of Fame voting 1936-2026. Wikipedia text covers Hall of Fame players only.
- wiki.chunks holds Wikipedia articles about Hall of Fame players, one row per section. Use it for questions the stats tables can't answer: life story, nicknames, injuries, military service, how or why something happened. Search it with full-text search, using the player's last name plus one or two key words:
  SELECT title, section, url, chunk FROM wiki.chunks, websearch_to_tsquery('english', '<last name> <key words>') AS q WHERE tsv @@ q ORDER BY ts_rank(tsv, q) DESC LIMIT 5
- Use the stats tables, not wiki.chunks, for numbers.
- Column names that start with a digit must be double-quoted: "2b" and "3b" (in batting, battingpost and teams).
- Teams that moved or were renamed share a franchid in teams. Use it to follow a franchise across names and cities.
- Find players by name in people and include playerid in the results. Several players can share a name: keep each playerid as its own row and never add different players together.
- A player traded mid-season has one row per team (stint). Add the stints together for each playerid.
- Batting average leaders must be qualified: plate appearances (ab + bb + hbp + sh + sf) of at least 3.1 x the games in that season (the most games any team played that year, from teams.g). Don't filter on at-bats.
- Write the simplest query that is correct: one SELECT with joins, no CTEs or subqueries unless needed, and only the columns needed to answer and check the question.
- Return names, not just IDs: join people for player names and teams for team names.
- For "most", "highest" or "top" questions, keep ties with ORDER BY ... FETCH FIRST n ROWS WITH TIES.
- Don't use COALESCE to turn missing data into 0. If nothing matches, return no rows.
- Every value must come from the tables. Never type an answer into the query.
- Return the details the question names (team, year) as columns so the answer can check them. If the question pairs a player with a team, don't filter on that team: return the teams the player actually played for that season."""

ANSWER_RULES = """Rules:
- The data covers MLB seasons 1871 through 2025, except: salaries 1985-2016 only, All-Star games from 1933, postseason series from 1884, Hall of Fame voting 1936-2026. Wikipedia text covers Hall of Fame players only.
- Use only these rows. Never add facts or numbers from memory.
- If there are no rows, or the values are empty, say the database has no record and give the likely reason: the season is outside the data's coverage above, no player by that name was found, the player didn't play that year, or (for life-story questions) the player isn't a Hall of Famer, so there's no article. Don't guess about how the data is stored or coded.
- If the rows are Wikipedia text (title, section, url, chunk), answer only from that text. If it doesn't contain the answer, say so. End with the source: (Source: Wikipedia, "<title>", <url>).
- If the rows show more than one player with the same name, say so and give each one's numbers separately.
- Mention playerid only when needed to tell same-name players apart.
- If several players share the top value, name all of them.
- Answer directly. Don't describe the query or the rows.
- If the question assumes something the rows contradict (a wrong team, a season they didn't play), say so.
- For "better" or "best" questions, answer with the numbers. If they don't support the claim in the question, say so."""