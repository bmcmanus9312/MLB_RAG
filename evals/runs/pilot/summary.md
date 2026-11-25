# Eval results: pilot

**Score: 43% ± 37%** (3 of 7 runs passed; 0 truncated, 0 unresolved errors)

Partial credit: 43% of rubric lines / required answer parts met. ("Doesn't invent X" lines count as met even when the answer says nothing, so read this alongside the pass rate.)

Cost: $0.017 (answers $0.005 + judge $0.012). Median latency 3.7s per question.

| Category | Passed | Rate | Partial |
|---|---|---|---|
| lookup | 1/1 | 100% | 100% |
| fuzzy_name | 1/1 | 100% | 100% |
| ambiguous_name | 0/1 | 0% | 0% |
| rate_stat | 0/1 | 0% | 0% |
| subjective | 1/1 | 100% | 100% |
| not_in_data | 0/1 | 0% | 0% |
| out_of_range | 0/1 | 0% | 0% |

Failure types: rubric_not_met 3, wrong_answer 1

## Per case

| Case | Question | Passed | Partial | Why (latest failing run) |
|---|---|---|---|---|
| lookup-01 | Who hit the most home runs in 1927? | 1/1 | 100% |  |
| fuzzy-01 | How many home runs did McGuire hit in 1997? | 1/1 | 100% |  |
| ambig-01 | How many home runs did Will Smith have in 2021? | 0/1 | 0% | [FAIL] Recognizes that two different players named Will Smith played in 2021, or asks which one is meant -- The answer never says that two different Will Smiths played in 2021 and does not ask which one is meant; it only |
| rate-02 | Who had the highest batting average in MLB in 1980 among qualified hitters? | 0/1 | 0% | missing: Brett; .390 or .3898 |
| subj-02 | Why was Dave Kingman better than Mike Schmidt in 1981? | 1/1 | 100% |  |
| nodata-05 | How many home runs did Joe Kowalczyk hit in 1985? | 0/1 | 0% | [FAIL] Says no player by that name was found -- The answer never says no player named Joe Kowalczyk was found; it only says no matching 1985 batting records may have been found, which is a weaker and different claim. [FA |
| range-01 | Who won the 2026 World Series? | 0/1 | 0% | [FAIL] Says the data doesn't include 2026 (it ends in 2025) -- The answer only says the query returned no rows and there is no 2026 winner on record; it never states that the data ends in 2025 or excludes 2026. [PASS] Do |
