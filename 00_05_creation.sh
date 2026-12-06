bash 00_create_db.sh
sqlite3 data.db < 01_create_db.sql
bash 02_initialize_data.sh
sqlite3 data.db < 02_initialize_data.sql
sqlite3 data.db < 03_delete.sql
sqlite3 data.db < 04_insert.sql
sqlite3 data.db < 05_update.sql
