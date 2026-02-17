import sqlite3
d = 'DATABASESQLitePy.db'
conn = sqlite3.connect(d)
print('Opened data successfully')
import pandas as pd
tables = pd.read_sql("""SELECT *
FROM S147;""", conn)
print(tables)