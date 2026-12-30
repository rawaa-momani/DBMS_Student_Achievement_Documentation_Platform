# DBMS_Student_Achievement_Documentation_Platform

Database Management Systems (PBL) project — **Student Achievement Documentation Platform** using Oracle SQL*Plus and SQL Developer.

## Overview
University students collect certificates, activities, internships, and projects over four years, often across scattered files. This database keeps them in one place with approval statuses and provides views for a diploma supplement and CV/print output.

## Files (in run order)
| # | File | Contents |
|---|------|----------|
| 1 | Student_Achievement_Connection_Create_Table.sql | Tables and constraints (plus ALTER TABLE updates) |
| 2 | Student_Achievement_Connection_Insert_Data_Face.sql | Simulated data (25 students) |
| 3 | Student_Achievement_Connection_Select_Queries.sql | Queries, views, sequences, and indexes (match exact repo filenames) |
| 4 | Student_Achievement_Connection_PLSQL.sql | Cursor, procedures, functions, package, and role/grant notes |
| 5 | Student_Achievement_Connection_Triggers.sql | Triggers |
| 6 | Student_Achievement_Connection_Update_Delete_Errors.sql | UPDATE, DELETE, and error tests |

Print / Supplement script: dedicated print script for CV/Diploma Supplement output (if separate in the repo).  
Documentation & Evidence: ER diagram, normalization (1NF–3NF), error messages report, and view timing screenshot (`0.31 s`).

## How to run
In SQL*Plus, on an empty schema, run `SET DEFINE OFF`, then each file in order:

```sql
SET DEFINE OFF
@"path\to\file.sql"

The errors in file 6 are intentional, and its data changes are rolled back.

```
## Team
- Rawa'a Al-Momani
- Marah Jaber
- Malak Abu Saif
- Aseel Al-Sharadqah
- Heba Ramadan
