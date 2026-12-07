# Enabled foreign keys in SQLite
echo "PRAGMA foreign_keys = ON;" >> ~/.sqliterc
# Initialized the SQLite database
rm -f data.db
sqlite3 data.db "VACUUM;"
