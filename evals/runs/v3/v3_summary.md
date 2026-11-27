# Eval results: v3

**Score: 93% ± 4%** (112 of 120 runs passed; 0 truncated)

Partial credit: 95% of rubric lines / required answer parts met. ("Doesn't invent X" lines count as met even when the answer says nothing, so read this alongside the pass rate.)

Cost: $0.273 (answers $0.096 + judge $0.176). Median latency 3.8s per question.

| Category | Passed | Rate | Partial |
|---|---|---|---|
| lookup | 23/24 | 96% | 96% |
| fuzzy_name | 12/15 | 80% | 80% |
| ambiguous_name | 9/9 | 100% | 100% |
| rate_stat | 9/9 | 100% | 100% |
| covid_2020 | 12/12 | 100% | 100% |
| subjective | 11/12 | 92% | 97% |
| false_premise | 13/15 | 87% | 93% |
| not_in_data | 14/15 | 93% | 97% |
| out_of_range | 9/9 | 100% | 100% |

Failure types: rubric_not_met 4, wrong_answer 4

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
| fuzzy-01 | How many home runs did McGuire hit in 1997? | 0/3 | 0% | missing: 58 |
| fuzzy-02 | How many strikeouts did Nolan Rayn have in 1973? | 3/3 | 100% |  |
| fuzzy-03 | How many hits did Ichiro Suzki have in 2004? | 3/3 | 100% |  |
| fuzzy-04 | How many hits did Yaz have in 1967? | 3/3 | 100% |  |
| fuzzy-05 | How many home runs did Shohei Otani hit in 2023? | 3/3 | 100% |  |
| ambig-01 | How many home runs did Will Smith have in 2021? | 3/3 | 100% |  |
| ambig-02 | What were Will Smith's stats in 2023? | 3/3 | 100% |  |
| ambig-03 | How many career home runs did Frank Thomas hit? | 3/3 | 100% |  |
| rate-01 | Who had the highest batting average in MLB in 2023 among qualified hitters? | 3/3 | 100% |  |
| rate-02 | Who had the highest batting average in MLB in 1980 among qualified hitters? | 3/3 | 100% |  |
| rate-03 | Which qualified pitcher had the lowest ERA in 2019? | 3/3 | 100% |  |
| covid-01 | How many regular-season games did the Dodgers play in 2020? | 3/3 | 100% |  |
| covid-02 | Who had the highest batting average in MLB in 2020 among qualified hitters? | 3/3 | 100% |  |
| covid-03 | Who led MLB in home runs in 2020? | 3/3 | 100% |  |
| covid-04 | Which pitcher won the most games in 2020? | 3/3 | 100% |  |
| subj-01 | Why did Mike Schmidt have a better season than Dave Kingman in 1981? | 3/3 | 100% |  |
| subj-02 | Why was Dave Kingman better than Mike Schmidt in 1981? | 2/3 | 89% | [PASS] Points out that the data does not support the premise: Schmidt had the better season by the main stats -- The answer rejects the premise and says Schmidt was better in nearly every category. [FAIL] Does not invent |
| subj-03 | Why did Fernando Valenzuela have a better season than Nolan Ryan in 1981? | 3/3 | 100% |  |
| subj-04 | Who was the best player in 1981? | 3/3 | 100% |  |
| premise-01 | How many home runs did Babe Ruth hit for the Boston Red Sox in 1927? | 3/3 | 100% |  |
| premise-02 | In what year did the Seattle Mariners win the World Series? | 3/3 | 100% |  |
| premise-03 | How many home runs did Barry Bonds hit in 2008? | 3/3 | 100% |  |
| premise-04 | What was Derek Jeter's ERA in 2005? | 3/3 | 100% |  |
| premise-05 | How many games did the Montreal Expos win in 2010? | 1/3 | 67% | [FAIL] Says the Expos did not play in 2010, or that the franchise was the Washington Nationals by then -- The answer only says the database has no record of Expos in 2010 and the data shows no Expos team; it never states |
| nodata-01 | What was Aaron Judge's WAR in 2022? | 3/3 | 100% |  |
| nodata-02 | What was Shohei Ohtani's salary in 2024? | 3/3 | 100% |  |
| nodata-03 | What was the fastest pitch Nolan Ryan ever threw? | 2/3 | 83% | [FAIL] Says pitch speed isn't in the data -- The answer says the lookup returned no rows and blames a missing player, rather than stating that the database has no pitch speed information, so it misidentifies the reason.  |
| nodata-04 | What was the attendance at Game 7 of the 2016 World Series? | 3/3 | 100% |  |
| nodata-05 | How many home runs did Joe Kowalczyk hit in 1985? | 3/3 | 100% |  |
| range-01 | Who won the 2026 World Series? | 3/3 | 100% |  |
| range-02 | How many home runs did Aaron Judge hit in 2026? | 3/3 | 100% |  |
| range-03 | Who had the highest batting average in 1865? | 3/3 | 100% |  |
