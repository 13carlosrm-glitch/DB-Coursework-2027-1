"""Partial 2 queries run on the full updated warehouse (287,936 records).

Builds a SQLite copy of the observatory's SQL workspace tables (records, catalogs)
from the frozen catalogue files of Seismic_Data_Geosciences and runs the three
relational-algebra queries. Usage:
    python build_and_query.py /path/to/Seismic_Data_Geosciences
"""
import json, sqlite3, sys, pathlib, csv

repo = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else '.')
dist = repo / 'system/dist'
cat_meta = json.load(open(dist / 'data/catalogs.json'))['catalogs']
db = sqlite3.connect(':memory:')
db.executescript("""
CREATE TABLE catalogs (catalogue_id TEXT PRIMARY KEY, label TEXT, provider TEXT, snapshot TEXT);
CREATE TABLE records (record_key TEXT PRIMARY KEY, catalogue_id TEXT NOT NULL REFERENCES catalogs(catalogue_id),
  event_id TEXT, time TEXT, year INTEGER, mag REAL, mag_type TEXT, latitude REAL, longitude REAL, depth_km REAL);
""")
for c in cat_meta:
    db.execute('INSERT INTO catalogs VALUES (?,?,?,?)', (c['id'], c['label']['en'], c['provider'], c.get('snapshot')))
    d = json.load(open(dist / c['events_url']))
    F = {k: i for i, k in enumerate(d['fields'])}
    db.executemany('INSERT INTO records VALUES (?,?,?,?,?,?,?,?,?,?)', [
        (c['id'] + '~' + str(r[F['id']]), c['id'], str(r[F['id']]), r[F['time']], int(r[F['time']][:4]),
         r[F['mag']], r[F['magType']], r[F['latitude']], r[F['longitude']], r[F['depth']]) for r in d['rows']])
total = db.execute('SELECT COUNT(*) FROM records').fetchone()[0]
print('records:', total, '| per catalogue:', db.execute('SELECT catalogue_id, COUNT(*) FROM records GROUP BY 1').fetchall())

QUERIES = {
 'consulta-01': ("SSN historical earthquakes with magnitude >= 7.0",
   "π record_key, time, year, mag, latitude, longitude (σ catalogue_id = 'ssn-mx-historical' ∧ mag ≥ 7.0 (records))",
   """SELECT record_key, time, year, mag, latitude, longitude FROM records
WHERE catalogue_id = 'ssn-mx-historical' AND mag >= 7.0 ORDER BY time;"""),
 'consulta-02': ("Earthquakes before 1950 with magnitude > 6.5, any catalogue",
   "π catalogue_id, record_key, year, mag, latitude, longitude (σ year < 1950 ∧ mag > 6.5 (records))",
   """SELECT catalogue_id, record_key, year, mag, latitude, longitude FROM records
WHERE year < 1950 AND mag > 6.5 ORDER BY year, catalogue_id;"""),
 'consulta-03': ("Earthquakes with magnitude >= 7.5 with their source catalogue",
   "π r.record_key, r.year, r.mag, c.catalogue_id, c.label, c.provider (ρ r (σ mag ≥ 7.5 (records)) ⋈ r.catalogue_id = c.catalogue_id ρ c (catalogs))",
   """SELECT r.record_key, r.year, r.mag, c.catalogue_id, c.label, c.provider
FROM (SELECT * FROM records WHERE mag >= 7.5) AS r
JOIN catalogs AS c ON r.catalogue_id = c.catalogue_id ORDER BY r.year;"""),
}
out = pathlib.Path(__file__).with_name('results'); out.mkdir(exist_ok=True)
summary = {}
for name, (question, algebra, sql) in QUERIES.items():
    cur = db.execute(sql); rows = cur.fetchall(); cols = [x[0] for x in cur.description]
    with open(out / f'{name}.csv', 'w', newline='') as f:
        w = csv.writer(f); w.writerow(cols); w.writerows(rows)
    summary[name] = {'question': question, 'algebra': algebra, 'sql': sql, 'rows': len(rows)}
    print(f'\n{name}: {question} -> {len(rows)} rows'); [print('  ', r) for r in rows[:5]]
json.dump({'total_records': total, 'queries': summary}, open(out / 'summary.json', 'w'), indent=2, ensure_ascii=False)
