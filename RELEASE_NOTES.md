## What's new in 1.8.0

**PostgreSQL is SpecForge's server database; Oracle is no longer supported.** SpecForge could keep its own data in
Oracle (19c and later) since 1.5.0. That is removed: the Oracle driver, the `oracle` profile and its migration scripts
are gone, and the download is smaller. On a shared server, SpecForge keeps its data in PostgreSQL (15 and later),
with the `postgres` profile. For one person on their own computer, the built-in database is unchanged.

- **Connecting to PostgreSQL:** give the database in the environment: `SPECFORGE_DB_URL`
  (e.g. `jdbc:postgresql://db-host:5432/specforge`), `SPECFORGE_DB_USERNAME` and `SPECFORGE_DB_PASSWORD`, and start
  with `--spring.profiles.active=postgres`.
- **Moving to PostgreSQL:** stop SpecForge, then run it once with
  `--specforge.copy-from.url=jdbc:h2:file:<data folder>/specbuilder --specforge.copy-from.username=sa` and the
  `postgres` profile. It copies everything (projects, users, roles, approvals, history, repositories, the canonical
  registry) in one step, checks the row counts, and stops; if anything fails, nothing is changed.
- **If you run SpecForge on Oracle today:** stay on 1.7.1 until your data is in PostgreSQL. Moving data out of Oracle
  isn't part of 1.8.0.
- **Database designs are unaffected:** Oracle is still a dialect for the databases you design in a project (their
  DDL, ER diagram and generated code).

## Also in 1.7.1

- Copying a database into PostgreSQL works with every database (it failed on empty references before).
- The semantic analysis keeps its memory in bounds when many objects share a field name.
