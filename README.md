# SQL Tutorial with PLINK data

## Assignment

The following assignment is to assess proficiency with SQL by:
1. Creating a SQLite database with tables associated with PLINK's long-format.
2. Running basic SQL queries on the resultant database.

## Requirements

Install pixi, a package manager and virtual environment tool. It is backed by conda and includes the requirements for working on this project. The easiest option is to load it on the CRC:
```bash
# load pixi
module load pixi
# while in top folder of this repository
pixi shell
```

This puts you in a virtual environment with SQLite and harlequin installed.

## Viewing your Tables

You can start the harlequin SQL browser using the following command from the root of this project:
```bash
harlequin data.db
```

You will need to manually run script 00 first to initialize an empty SQLite database:
```bash
bash 00_create_db.sh
```
> [!WARNING]
> It is easiest to at least finish and run script 01 before opening with harlequin. Without this, the `Data Catalog`, your schema/tables, will be incorrect.

You can also edit and update your queries in the editor with CTRL+o to open the script files and run then directly within the tool. This tool is a TUI (terminal user interface), so you can use this directly on the CRC. You may even save your SQL files from within harlequin with CTRL+s. Keep an eye on the hotkey list at the bottom of the TUI for guidance. This tool also supports mouse inputs so you can use it like a normal application (you can click through the tabs and click the windows to select them).

> [!NOTE]
> The following SQL query should be helpful to execute as you test 03, 04, and 05:
> ```sql
> SELECT * FROM lgen
>    WHERE fid=1003 AND iid=1003 AND var='rs9'
>```

## Scripts, Data, and Folders

Scripts beginning with a number ("00", "01", etc) and ending in ".sql" are the files that require you to write your SQL commands. The project data lives in the `./data` directory and your results live in `./results`.
> [!NOTE]
> Script 02 is an exception and does not require editing.

The `run.sh` script runs all of your SQL scripts while `submission.sh` concatenates your SQL scripts into one file to submit. The submission file is named `submission.txt` and is created in the root of this repository.

Scripts can also be be run individually using the SQLite cli, for example:
```bash
sqlite3 data.db < 01_create_db.sql
```
