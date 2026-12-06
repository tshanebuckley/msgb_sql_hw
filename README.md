# SQL Tutorial with PLINK data

## Assignment

The following assingnment is to assess proficiency with SQL by:
1. Creating a SQLite database with tables associated with PLINK's long-format.
2. Running basic sql queries on the resultant database.

## Requirements

Install pixi, a package manager and virtual envrionment tool. It is backed by conda and includes the requirements for working on this project. The easiest option is to load it on the CRC:
```
# load pixi
module load pixi
# while in top folder of this repository
pixi shell
```

This puts you in a virtual envrionment with sqlite and harlequin installed.

## Viewing your Tables

You can start the harlequin sql browser using the following command from the root of this project:
```
harlequin data.db
```

You will need to manually run script 00 first to initialize an empty SQLite database:
```
bash 00_create_db.sh
```

You can also edit and udpate your queries in the editor with CTRL+o to open the script files and run then directly within the tool. This tool is a TUI (terminal user interface), so you can use this directly on the CRC. You may even save your sql files from within harlequin with CTRL+s. Keep an eye on the hotkey list at the bottom of the TUI for guidance.

## Scripts, Data, and Folders

Scripts beginning with a number ("00", "01", etc) and ending in ".sql" are the files that require you to write your sql commands. NOTE: script 02 is an exception and does not require editing. The project data lives in the `./data` directory and your results live in `./results`.

The `run.sh` script runs all of your sql scripts while `submission.sh` concatenates your sql scripts into one file to submit. The submission file is named `submission.txt` and it created in the root of this repository.
