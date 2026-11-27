# Eval results: v3-check

**Score: 83% ± 17%** (15 of 18 runs passed; 0 truncated)

Partial credit: 83% of rubric lines / required answer parts met. ("Doesn't invent X" lines count as met even when the answer says nothing, so read this alongside the pass rate.)

Cost: $0.058 (answers $0.015 + judge $0.043). Median latency 4.5s per question.

| Category | Passed | Rate | Partial |
|---|---|---|---|
| fuzzy_name | 0/3 | 0% | 0% |
| subjective | 3/3 | 100% | 100% |
| false_premise | 9/9 | 100% | 100% |
| not_in_data | 3/3 | 100% | 100% |

Failure types: wrong_answer 3

## Per case

| Case | Question | Passed | Partial | Why (latest failing run) |
|---|---|---|---|---|
| fuzzy-01 | How many home runs did McGuire hit in 1997? | 0/3 | 0% | missing: 58 |
| subj-02 | Why was Dave Kingman better than Mike Schmidt in 1981? | 3/3 | 100% |  |
| premise-01 | How many home runs did Babe Ruth hit for the Boston Red Sox in 1927? | 3/3 | 100% |  |
| premise-02 | In what year did the Seattle Mariners win the World Series? | 3/3 | 100% |  |
| premise-05 | How many games did the Montreal Expos win in 2010? | 3/3 | 100% |  |
| nodata-02 | What was Shohei Ohtani's salary in 2024? | 3/3 | 100% |  |
