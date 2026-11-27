"""
Collect Wikipedia articles for Hall of Fame players into data/wiki/articles.csv.
    uv run collect_wiki.py      # all players
    uv run collect_wiki.py N    # TEST first N players only
    Each run overwrites the previous so no issues to rerun if necessary
"""
import csv
import json
import os
import re
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path

from dotenv import load_dotenv

from ask import connect

### CONFIGS ###
WIKIDATA_URL = 'https://query.wikidata.org/sparql'
WIKIPEDIA_URL = 'https://en.wikipedia.org/w/api.php'
OUT_FILE = Path('data/wiki/articles.csv')

load_dotenv()

EMAIL = os.getenv('EMAIL')

# Identify scraper for Wiki (increases requests to 200/min with identifying email)
UA = f'baseball-rag/0.1 (RAG Project: Wikipedia, https://github.com/bmcmanus9312/MLB_RAG, {EMAIL})'

# sections to exclude
END_SECTIONS = r'\n== (?:See also|Notes|References|External links|Further reading) ==\n'

# players missed in first scrape (Negro league players have different tags)
MANUAL_TITLES = {
    'g/grantfr99': 'Frank Grant (baseball)',
    'l/leonabu99': 'Buck Leonard',
    'm/mendejo99': 'José Méndez',
    's/santolo99': 'Louis Santop',
    's/smithhi99': 'Hilton Smith',
    's/steartu99': 'Turkey Stearnes',
    's/suttlmu99': 'Mule Suttles',
    't/torricr99': 'Cristóbal Torriente',
    'w/wellswi99': 'Willie Wells',
    'w/willijo99': 'Smokey Joe Williams',
    'w/wilsoju99': 'Jud Wilson',
}

def post_json(url, params, accept='application/json'):
    body = urllib.parse.urlencode(params).encode()
    req = urllib.request.Request(url, data=body, headers={'User-Agent': UA, 'Accept': accept})
    with urllib.request.urlopen(req, timeout=60) as resp:
        return json.load(resp)

# uses PostgreSQL script to pull required info for HOF players (using players only for this version)
# returns player_name, playerid, wikidata_bbref
# [('Hank Aaron', 'aaronha01', 'a/aaronha01'), (...)]
rows = connect().execute(Path('hof_players_wikidata.sql').read_text()).fetchall()

# Data Integrity check before running the whole script
# Limits to n players before main run
if len(sys.argv) > 1:
    rows = rows[:int(sys.argv[1])]

# Wikidata: Baseball-Reference ID -> English Wikipedia article, one request for all players
values = ' '.join(f'"{bbref}"' for _, _, bbref in rows)

sparql = f'''
SELECT ?bbref ?article WHERE {{
  VALUES ?bbref {{ {values} }}
  ?player wdt:P1825 ?bbref .
  ?article schema:about ?player ;
           schema:isPartOf <https://en.wikipedia.org/> .
}}'''

bindings = post_json(WIKIDATA_URL, params={'query': sparql},
                    accept='application/sparql-results+json')['results']['bindings']

articles = {b['bbref']['value']: b['article']['value'] for b in bindings}
for bbref, title in MANUAL_TITLES.items():
    articles.setdefault(bbref, 'https://en.wikipedia.org/wiki/' + urllib.parse.quote(title.replace(' ', '_')))


missing = [name for name, _, bbref in rows if bbref not in articles]
# confirms players have English Wiki pages
print(f'Wikidata: {len(articles)} of {len(rows)} players have an English Wikipedia article')
if missing:
    print('No article found for:', ', '.join(missing))

# fetch article text, trim the unnecessary sections
# writes one CSV row per player
found = [(playerid, articles[bbref]) for _, playerid, bbref in rows if bbref in articles]
OUT_FILE.parent.mkdir(parents=True, exist_ok=True)
with open(OUT_FILE, 'w', newline='', encoding='utf-8') as f:
    writer = csv.writer(f)
    writer.writerow(['playerid', 'title', 'url', 'text'])
    for i, (playerid, url) in enumerate(found, 1):
        title = urllib.parse.unquote(url.split('/wiki/', 1)[1]).replace('_', ' ')
        page = post_json(WIKIPEDIA_URL, params={
            'action': 'query', 'prop': 'extracts', 'explaintext': 1, 'titles': title,
            'format': 'json', 'formatversion': 2, 'redirects': 1,
        })['query']['pages'][0]
        text = re.split(END_SECTIONS, page.get('extract', ''))[0].strip()
        writer.writerow([playerid, title, url, text])
        print(f'[{i}/{len(found)}] {title}: {len(text.split()):,} words')
        time.sleep(1)  # sleep to prevent rate-limit (200/min)

print(f'Saved {OUT_FILE}')
