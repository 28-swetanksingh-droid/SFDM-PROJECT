# AI-use log

One row per use. Record what was verified against real Python/SQL output.

| Stage | Date | Tool | What AI did | How we verified | Who |
|-------|------|------|-------------|-----------------|-----|
| 1 | `<date>` | Claude | Organised the Stage 1 write-up from the email evidence | Checked dates and wording against the email | `<name>` |
| 2 | `<date>` | Claude | Drafted the analysis plan; ran dataset checks; wrote `00_schema_split.sql` | Re-ran `scripts/build_database.py`; row counts equal 10,127 in every table and the joined view; churn 16.07% matches the raw file | `<name>` |
| 3 | | | | | |
| 4 | | | | | |
| 5 | | | | | |
| Final | | | | | |
