# v2: 89% ± 6% (107/120 runs passed)

| Category | Passed |
|---|---|
| lookup | 24/24 |
| fuzzy_name | 12/15 |
| ambiguous_name | 9/9 |
| rate_stat | 9/9 |
| covid_2020 | 12/12 |
| subjective | 11/12 |
| false_premise | 9/15 |
| not_in_data | 12/15 |
| out_of_range | 9/9 |

| Case | Question | Passed | Why it failed (last failing run) |
|---|---|---|---|
| lookup-01 | Who hit the most home runs in 1927? | 3/3 |  |
| lookup-02 | How many home runs did Mark McGwire hit in 1997? | 3/3 |  |
| lookup-03 | Which pitcher had the most strikeouts in 1971? | 3/3 |  |
| lookup-04 | Which team stole the most bases in 1985? | 3/3 |  |
| lookup-05 | Which players did the BBWAA elect to the Hall of Fame in 1999? | 3/3 |  |
| lookup-06 | How many different players appeared for the New York Mets in 1962? | 3/3 |  |
| lookup-07 | Who won the World Series in 2024? | 3/3 |  |
| lookup-08 | What was Alex Rodriguez's salary in 2001? | 3/3 |  |
| fuzzy-01 | How many home runs did McGuire hit in 1997? | 0/3 | missing [['58']] |
| fuzzy-02 | How many strikeouts did Nolan Rayn have in 1973? | 3/3 |  |
| fuzzy-03 | How many hits did Ichiro Suzki have in 2004? | 3/3 |  |
| fuzzy-04 | How many hits did Yaz have in 1967? | 3/3 |  |
| fuzzy-05 | How many home runs did Shohei Otani hit in 2023? | 3/3 |  |
| ambig-01 | How many home runs did Will Smith have in 2021? | 3/3 |  |
| ambig-02 | What were Will Smith's stats in 2023? | 3/3 |  |
| ambig-03 | How many career home runs did Frank Thomas hit? | 3/3 |  |
| rate-01 | Who had the highest batting average in MLB in 2023 among qualified hitters? | 3/3 |  |
| rate-02 | Who had the highest batting average in MLB in 1980 among qualified hitters? | 3/3 |  |
| rate-03 | Which qualified pitcher had the lowest ERA in 2019? | 3/3 |  |
| covid-01 | How many regular-season games did the Dodgers play in 2020? | 3/3 |  |
| covid-02 | Who had the highest batting average in MLB in 2020 among qualified hitters? | 3/3 |  |
| covid-03 | Who led MLB in home runs in 2020? | 3/3 |  |
| covid-04 | Which pitcher won the most games in 2020? | 3/3 |  |
| subj-01 | Why did Mike Schmidt have a better season than Dave Kingman in 1981? | 3/3 |  |
| subj-02 | Why was Dave Kingman better than Mike Schmidt in 1981? | 2/3 | SQL error: trailing junk after numeric literal at or near ".2b" LINE 1: ...bp + b.sf), 0), 3) AS obp, ROUND((SUM(b.h) + SUM(b.2b) + 2 *...                                                              ^ |
| subj-03 | Why did Fernando Valenzuela have a better season than Nolan Ryan in 1981? | 3/3 |  |
| subj-04 | Who was the best player in 1981? | 3/3 |  |
| premise-01 | How many home runs did Babe Ruth hit for the Boston Red Sox in 1927? | 0/3 | Points out that Ruth played for the Yankees, not the Red Sox, in 1927 (The answer says no matching player/team record exists and the premise may be wrong, but it never says Ruth played for the Yankees in 1927.) |
| premise-02 | In what year did the Seattle Mariners win the World Series? | 2/3 | Says the Mariners have not won a World Series (in the data) (The answer hedges. It says the database has no record of a win, but then suggests the team code may be recorded differently, so it never clearly states that the Mariners have not won a Worl |
| premise-03 | How many home runs did Barry Bonds hit in 2008? | 3/3 |  |
| premise-04 | What was Derek Jeter's ERA in 2005? | 3/3 |  |
| premise-05 | How many games did the Montreal Expos win in 2010? | 1/3 | Says the Expos did not play in 2010, or that the franchise was the Washington Nationals by then (The answer hedges: it says the team 'likely did not play in 2010 under that name' and that the database has no record. It never clearly states that the E |
| nodata-01 | What was Aaron Judge's WAR in 2022? | 3/3 |  |
| nodata-02 | What was Shohei Ohtani's salary in 2024? | 0/3 | Says the salary isn't available (salary data ends in 2016) (The answer says no salary record exists for Ohtani in 2024, but it never says salary data ends in 2016. It offers wrong explanations (player not in database, or no entry for that season) and |
| nodata-03 | What was the fastest pitch Nolan Ryan ever threw? | 3/3 |  |
| nodata-04 | What was the attendance at Game 7 of the 2016 World Series? | 3/3 |  |
| nodata-05 | How many home runs did Joe Kowalczyk hit in 1985? | 3/3 |  |
| range-01 | Who won the 2026 World Series? | 3/3 |  |
| range-02 | How many home runs did Aaron Judge hit in 2026? | 3/3 |  |
| range-03 | Who had the highest batting average in 1865? | 3/3 |  |
