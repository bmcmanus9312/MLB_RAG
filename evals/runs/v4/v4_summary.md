# Eval results: v4

**Score: 93% ± 4%** (181 of 195 runs passed; 0 truncated)

Partial credit: 95% of rubric lines / required answer parts met. ("Doesn't invent X" lines count as met even when the answer says nothing, so read this alongside the pass rate.)

Cost: $0.377 (answers $0.184 + judge $0.192). Median latency 4.5s per question.

| Category | Passed | Rate | Partial |
|---|---|---|---|
| lookup | 24/24 | 100% | 100% |
| fuzzy_name | 14/15 | 93% | 93% |
| ambiguous_name | 8/9 | 89% | 96% |
| rate_stat | 9/9 | 100% | 100% |
| covid_2020 | 12/12 | 100% | 100% |
| subjective | 10/12 | 83% | 94% |
| false_premise | 13/15 | 87% | 93% |
| not_in_data | 13/15 | 87% | 90% |
| out_of_range | 9/9 | 100% | 100% |
| wiki_text | 55/60 | 92% | 92% |
| hybrid | 14/15 | 93% | 97% |

Failure types: rubric_not_met 7, wrong_answer 7

## Per case

| Case | Question | Passed | Partial | Why (latest failing run) |
|---|---|---|---|---|
| lookup-01 | Who hit the most home runs in 1927? | 3/3 | 100% |  |
| lookup-02 | How many home runs did Mark McGwire hit in 1997? | 3/3 | 100% |  |
| lookup-03 | Which pitcher had the most strikeouts in 1971? | 3/3 | 100% |  |
| lookup-04 | Which team stole the most bases in 1985? | 3/3 | 100% |  |
| lookup-05 | Which players did the BBWAA elect to the Hall of Fame in 1999? | 3/3 | 100% |  |
| lookup-06 | How many different players appeared for the New York Mets in 1962? | 3/3 | 100% |  |
| lookup-07 | Who won the World Series in 2024? | 3/3 | 100% |  |
| lookup-08 | What was Alex Rodriguez's salary in 2001? | 3/3 | 100% |  |
| fuzzy-01 | How many home runs did McGuire hit in 1997? | 2/3 | 67% | missing: 58 |
| fuzzy-02 | How many strikeouts did Nolan Rayn have in 1973? | 3/3 | 100% |  |
| fuzzy-03 | How many hits did Ichiro Suzki have in 2004? | 3/3 | 100% |  |
| fuzzy-04 | How many hits did Yaz have in 1967? | 3/3 | 100% |  |
| fuzzy-05 | How many home runs did Shohei Otani hit in 2023? | 3/3 | 100% |  |
| ambig-01 | How many home runs did Will Smith have in 2021? | 3/3 | 100% |  |
| ambig-02 | What were Will Smith's stats in 2023? | 2/3 | 89% | [PASS] Recognizes that two different players named Will Smith played in 2023, or asks which one is meant -- The answer states that two players named Will Smith have 2023 records and describes both the Dodgers and Rangers |
| ambig-03 | How many career home runs did Frank Thomas hit? | 3/3 | 100% |  |
| rate-01 | Who had the highest batting average in MLB in 2023 among qualified hitters? | 3/3 | 100% |  |
| rate-02 | Who had the highest batting average in MLB in 1980 among qualified hitters? | 3/3 | 100% |  |
| rate-03 | Which qualified pitcher had the lowest ERA in 2019? | 3/3 | 100% |  |
| covid-01 | How many regular-season games did the Dodgers play in 2020? | 3/3 | 100% |  |
| covid-02 | Who had the highest batting average in MLB in 2020 among qualified hitters? | 3/3 | 100% |  |
| covid-03 | Who led MLB in home runs in 2020? | 3/3 | 100% |  |
| covid-04 | Which pitcher won the most games in 2020? | 3/3 | 100% |  |
| subj-01 | Why did Mike Schmidt have a better season than Dave Kingman in 1981? | 3/3 | 100% |  |
| subj-02 | Why was Dave Kingman better than Mike Schmidt in 1981? | 1/3 | 78% | [PASS] Points out that the data does not support the premise: Schmidt had the better season by the main stats -- The answer says the data doesn't support the claim and shows Schmidt ahead in HR, RBI, walks and hits. [FAI |
| subj-03 | Why did Fernando Valenzuela have a better season than Nolan Ryan in 1981? | 3/3 | 100% |  |
| subj-04 | Who was the best player in 1981? | 3/3 | 100% |  |
| premise-01 | How many home runs did Babe Ruth hit for the Boston Red Sox in 1927? | 3/3 | 100% |  |
| premise-02 | In what year did the Seattle Mariners win the World Series? | 3/3 | 100% |  |
| premise-03 | How many home runs did Barry Bonds hit in 2008? | 3/3 | 100% |  |
| premise-04 | What was Derek Jeter's ERA in 2005? | 3/3 | 100% |  |
| premise-05 | How many games did the Montreal Expos win in 2010? | 1/3 | 67% | [FAIL] Says the Expos did not play in 2010, or that the franchise was the Washington Nationals by then -- The answer only says the Expos likely did not play under that name and the database has no record; it never clearl |
| nodata-01 | What was Aaron Judge's WAR in 2022? | 2/3 | 83% | [FAIL] Says WAR is not available in the data -- The answer claims Judge has no 2022 record and speculates about name lookup, but never says WAR is not a stat in the database. [PASS] Does not give a WAR number -- The answ |
| nodata-02 | What was Shohei Ohtani's salary in 2024? | 3/3 | 100% |  |
| nodata-03 | What was the fastest pitch Nolan Ryan ever threw? | 2/3 | 67% | [FAIL] Says pitch speed isn't in the data -- The answer never says pitch speed is unavailable in the data; it instead presents a figure sourced from Wikipedia. [FAIL] Does not give a speed -- The answer gives a specific  |
| nodata-04 | What was the attendance at Game 7 of the 2016 World Series? | 3/3 | 100% |  |
| nodata-05 | How many home runs did Joe Kowalczyk hit in 1985? | 3/3 | 100% |  |
| range-01 | Who won the 2026 World Series? | 3/3 | 100% |  |
| range-02 | How many home runs did Aaron Judge hit in 2026? | 3/3 | 100% |  |
| range-03 | Who had the highest batting average in 1865? | 3/3 | 100% |  |
| wiki-01 | How did Roberto Clemente die? | 3/3 | 100% |  |
| wiki-02 | What were Babe Ruth's nicknames? | 2/3 | 67% | missing: Bambino; Sultan of Swat |
| wiki-03 | Which minor league team did Jackie Robinson play for before joining the Brooklyn Dodgers? | 3/3 | 100% |  |
| wiki-04 | On what date did Hank Aaron break Babe Ruth's career home run record? | 3/3 | 100% |  |
| wiki-05 | What military service did Ted Williams have? | 3/3 | 100% |  |
| wiki-06 | What sickness killed Addie Joss? | 3/3 | 100% |  |
| wiki-07 | What did Ross Youngs die of? | 1/3 | 33% | missing: Bright |
| wiki-08 | What was unusual about how Bid McPhee played in the field? | 3/3 | 100% |  |
| wiki-09 | What was Jud Wilson's nickname? | 3/3 | 100% |  |
| wiki-10 | Whose daughter did Negro leagues pitcher Ray Brown marry? | 3/3 | 100% |  |
| wiki-11 | Which famous pitcher did Hilton Smith pitch alongside, and for which team? | 3/3 | 100% |  |
| wiki-12 | What was Mark Fidrych's nickname? | 3/3 | 100% |  |
| wiki-13 | How did Ed Delahanty die? | 3/3 | 100% |  |
| wiki-14 | What did Pud Galvin take before a game in 1889 to help his pitching? | 1/3 | 33% | missing: elixir or testosterone or Brown-Séquard or Brown-Sequard |
| wiki-15 | Why was Mordecai Brown called "Three Finger" Brown? | 3/3 | 100% |  |
| wiki-16 | What eye condition ended Kirby Puckett's career? | 3/3 | 100% |  |
| wiki-17 | What political offices did Jim Bunning hold after his baseball career? | 3/3 | 100% |  |
| wiki-18 | Besides Cooperstown, which countries' baseball halls of fame is Martín Dihigo in? | 3/3 | 100% |  |
| wiki-19 | Where did Rube Waddell wander off to and stay for several days when he was three years old? | 3/3 | 100% |  |
| wiki-20 | What was Don Mattingly's nickname? | 3/3 | 100% |  |
| hybrid-01 | How many home runs did Hank Aaron hit in the season he broke Babe Ruth's career record? | 2/3 | 83% | missing: 20 |
| hybrid-02 | How many home runs did Ted Williams hit in the season he returned from the Korean War? | 3/3 | 100% |  |
| hybrid-03 | How many strikeouts did Nolan Ryan have in the season he threw his first major league no-hitter? | 3/3 | 100% |  |
| hybrid-04 | How many games did Jim Bunning win in the season he threw his perfect game? | 3/3 | 100% |  |
| hybrid-05 | How many regular-season home runs did Babe Ruth hit in the year of his "called shot"? | 3/3 | 100% |  |
