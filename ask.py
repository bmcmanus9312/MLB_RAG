### PACKAGE IMPORTS ###
import os
import sys

import anthropic
import psycopg

from dotenv import load_dotenv

from prompt_rules import SQL_RULES, ANSWER_RULES

### LOAD ENV FILES ###
load_dotenv()

LLM_KEY = os.getenv('RAG_ANTHROPIC_API_KEY')
PSQL_USER_KEY = os.getenv('READER_PASSWORD')
MODEL = 'claude-haiku-5-5'

### DATABASE CONNECTION ###
# Run using a local Postgres db
client = anthropic.Anthropic(api_key=LLM_KEY)

def connect():
    return psycopg.connect(
        host="localhost",
        dbname="baseball_rag",
        user="rag_read_only",
        password=PSQL_USER_KEY,
        autocommit=True,  # each query runs by itself, a failed one won't block the next one
    )

db = connect()

def ask_claude(prompt):
    response = client.messages.create(
        model=MODEL,
        max_tokens=16000,
        messages=[{"role": "user", "content": prompt}],
    )
    text = "".join(block.text for block in response.content if block.type == "text")
    return text, response

# 1. Describe the tables to Claude (read once at startup)
schema = "\n".join(
    f"{table}({columns})"
    for table, columns in db.execute("""
        SELECT CASE WHEN table_schema = 'lahman' THEN table_name ELSE table_schema || '.' || table_name END,
               string_agg(column_name || ' ' || data_type, ', ' ORDER BY ordinal_position)
        FROM information_schema.columns
        WHERE table_schema = 'lahman'
           OR (table_schema = 'wiki' AND table_name = 'chunks')  -- article sections only, not whole articles
        GROUP BY table_schema, table_name
        ORDER BY 1
    """)
)

# Granularity of result is to catch where errors occur so data dict can be properly created and instructions can be optimized
def ask(question, db=db):
    """Answer one question. Returns the SQL, rows, answer, any SQL error, and each Claude call."""
    result = {"sql": None, "columns": [], "rows": [], "error": None, "answer": None, "calls": []}

    # 2. asks LLM (Claude in this case) to write the SQL script to answer the question asked
    prompt = (
        f"PostgreSQL tables from the Lahman baseball database, plus wiki.chunks (Wikipedia text):\n{schema}\n\n"
        f"{SQL_RULES}\n\n"
        f"Write one SQL query that answers: {question}\n"
        "Reply with only the SQL. No explanation, no code fences."
    )

    sql, response = ask_claude(prompt)
    result["calls"].append((prompt, response))
    result["sql"] = sql.strip().removeprefix("```sql").removesuffix("```").strip()

    # 3. run
    try:
        cursor = db.execute(result["sql"])
        if cursor.description:
            result["columns"] = [col.name for col in cursor.description]
            result["rows"] = cursor.fetchmany(50)
    except psycopg.Error as e:
        result["error"] = str(e).strip()
        return result

    # 4. asks LLM to provide an answer from the query result
    prompt = (
        f"Question: {question}\n\nSQL:\n{result['sql']}\n\n"
        f"Columns: {result['columns']}\nRows: {result['rows']}\n\n"
        f"{ANSWER_RULES}\n\n"
        "Answer the question in one or two sentences using only these results."
    )
    result["answer"], response = ask_claude(prompt)
    result["calls"].append((prompt, response))
    return result

if __name__ == "__main__":
    question = sys.argv[1] if len(sys.argv) > 1 else input("Question: ")
    result = ask(question)
    print(f"SQL:\n{result['sql']}\n")
    print(f"SQL error: {result['error']}" if result["error"] else f"Answer: {result['answer']}")