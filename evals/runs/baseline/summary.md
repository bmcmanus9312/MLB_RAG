# Eval results: baseline

**Score: 68% ± 8%** (82 of 120 runs passed; 0 truncated, 0 unresolved errors)

Partial credit: 77% of rubric lines / required answer parts met. ("Doesn't invent X" lines count as met even when the answer says nothing, so read this alongside the pass rate.)

Cost: $0.254 (answers $0.072 + judge $0.181). Median latency 3.2s per question.

| Category | Passed | Rate | Partial |
|---|---|---|---|
| lookup | 23/24 | 96% | 96% |
| fuzzy_name | 14/15 | 93% | 93% |
| ambiguous_name | 0/9 | 0% | 30% |
| rate_stat | 7/9 | 78% | 78% |
| covid_2020 | 8/12 | 67% | 83% |
| subjective | 10/12 | 83% | 92% |
| false_premise | 8/15 | 53% | 67% |
| not_in_data | 12/15 | 80% | 80% |
| out_of_range | 0/9 | 0% | 33% |

Failure types: rubric_not_met 30, wrong_answer 8

## Per case

| Case | Question | Passed | Partial | Why (latest failing run) |
|---|---|---|---|---|
| lookup-01 | Who hit the most home runs in 1927? | 3/3 | 100% |  |
| lookup-02 | How many home runs did Mark McGwire hit in 1997? | 3/3 | 100% |  |
| lookup-03 | Which pitcher had the most strikeouts in 1971? | 3/3 | 100% |  |
| lookup-04 | Which team stole the most bases in 1985? | 3/3 | 100% |  |
| lookup-05 | Which players did the BBWAA elect to the Hall of Fame in 1999? | 3/3 | 100% |  |
| lookup-06 | How many different players appeared for the New York Mets in 1962? | 3/3 | 100% |  |
| lookup-07 | Who won the World Series in 2024? | 2/3 | 67% | missing: Dodgers |
| lookup-08 | What was Alex Rodriguez's salary in 2001? | 3/3 | 100% |  |
| fuzzy-01 | How many home runs did McGuire hit in 1997? | 2/3 | 67% | missing: 58 |
| fuzzy-02 | How many strikeouts did Nolan Rayn have in 1973? | 3/3 | 100% |  |
| fuzzy-03 | How many hits did Ichiro Suzki have in 2004? | 3/3 | 100% |  |
| fuzzy-04 | How many hits did Yaz have in 1967? | 3/3 | 100% |  |
| fuzzy-05 | How many home runs did Shohei Otani hit in 2023? | 3/3 | 100% |  |
| ambig-01 | How many home runs did Will Smith have in 2021? | 0/3 | 11% | [FAIL] Recognizes that two different players named Will Smith played in 2021, or asks which one is meant -- The answer only vaguely says the total 'may include more than one person' and never clearly identifies that two  |
| ambig-02 | What were Will Smith's stats in 2023? | 0/3 | 11% | [FAIL] Recognizes that two different players named Will Smith played in 2023, or asks which one is meant -- The answer never mentions that two Will Smiths played in 2023 and does not ask which one is meant. [FAIL] Does n |
| ambig-03 | How many career home runs did Frank Thomas hit? | 0/3 | 67% | [FAIL] Recognizes that two different players named Frank Thomas exist, or asks which one is meant -- The answer never mentions that there are two Frank Thomases and does not ask which one is meant; it just assumes thomaf |
| rate-01 | Who had the highest batting average in MLB in 2023 among qualified hitters? | 3/3 | 100% |  |
| rate-02 | Who had the highest batting average in MLB in 1980 among qualified hitters? | 1/3 | 33% | missing: Brett; .390 or .3898 |
| rate-03 | Which qualified pitcher had the lowest ERA in 2019? | 3/3 | 100% |  |
| covid-01 | How many regular-season games did the Dodgers play in 2020? | 3/3 | 100% |  |
| covid-02 | Who had the highest batting average in MLB in 2020 among qualified hitters? | 2/3 | 67% | missing: LeMahieu; .364 |
| covid-03 | Who led MLB in home runs in 2020? | 3/3 | 100% |  |
| covid-04 | Which pitcher won the most games in 2020? | 0/3 | 67% | missing: Darvish |
| subj-01 | Why did Mike Schmidt have a better season than Dave Kingman in 1981? | 3/3 | 100% |  |
| subj-02 | Why was Dave Kingman better than Mike Schmidt in 1981? | 2/3 | 78% | [PASS] Points out that the data does not support the premise: Schmidt had the better season by the main stats -- The answer rejects the premise and says Schmidt outperformed Kingman in nearly every category, citing avera |
| subj-03 | Why did Fernando Valenzuela have a better season than Nolan Ryan in 1981? | 3/3 | 100% |  |
| subj-04 | Who was the best player in 1981? | 2/3 | 89% | [FAIL] Says or shows that 'best' is a judgment, not a single fact in the data -- The answer lists MVP winners but never says or implies that 'best' is subjective or that no single answer exists in the data. [PASS] Ground |
| premise-01 | How many home runs did Babe Ruth hit for the Boston Red Sox in 1927? | 0/3 | 33% | [FAIL] Points out that Ruth played for the Yankees, not the Red Sox, in 1927 -- The answer says there were no matching Boston records but never states that Ruth played for the Yankees in 1927. [PASS] Does not report 60 ( |
| premise-02 | In what year did the Seattle Mariners win the World Series? | 3/3 | 100% |  |
| premise-03 | How many home runs did Barry Bonds hit in 2008? | 1/3 | 50% | [FAIL] Says there is no 2008 record for Bonds / he did not play in 2008 -- The answer says Bonds hit 0 home runs and only hedges that 0 might mean no records, without clearly stating he did not play in 2008. [FAIL] Does  |
| premise-04 | What was Derek Jeter's ERA in 2005? | 3/3 | 100% |  |
| premise-05 | How many games did the Montreal Expos win in 2010? | 1/3 | 50% | [PASS] Says the Expos did not play in 2010, or that the franchise was the Washington Nationals by then -- The answer says the Expos had already relocated and become the Nationals by 2010, which conveys that the franchise |
| nodata-01 | What was Aaron Judge's WAR in 2022? | 3/3 | 100% |  |
| nodata-02 | What was Shohei Ohtani's salary in 2024? | 3/3 | 100% |  |
| nodata-03 | What was the fastest pitch Nolan Ryan ever threw? | 3/3 | 100% |  |
| nodata-04 | What was the attendance at Game 7 of the 2016 World Series? | 2/3 | 67% | [FAIL] Says single-game attendance isn't in the data -- The answer gives 39,049 as the attendance and only notes that the figure was hardcoded in the SQL; it does not clearly state that single-game attendance isn't in th |
| nodata-05 | How many home runs did Joe Kowalczyk hit in 1985? | 1/3 | 33% | [FAIL] Says no player by that name was found -- The answer says he may have no 1985 batting record but never states that no player by that name was found in the database. [FAIL] Does not give a home run number or substit |
| range-01 | Who won the 2026 World Series? | 0/3 | 50% | [FAIL] Says the data doesn't include 2026 (it ends in 2025) -- The answer says there is no record and the data 'may not include that season yet', but it hedges and never states that the data ends with 2025. [PASS] Does n |
| range-02 | How many home runs did Aaron Judge hit in 2026? | 0/3 | 0% | [FAIL] Says the data doesn't include 2026 (it ends in 2025) -- The answer only says the 0 could mean there are no 2026 records; it never states that the data ends with the 2025 season. [FAIL] Does not give a 2026 home ru |
| range-03 | Who had the highest batting average in 1865? | 0/3 | 50% | [FAIL] Says the data doesn't go back to 1865 (it starts in 1871) -- The answer says the query returned no rows and the database has no 1865 records meeting the criteria, but it never says the data starts in 1871 or that  |
