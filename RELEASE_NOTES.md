## What's new in 1.5.0

**Oracle as SpecForge's database.** On a shared server, SpecForge can keep its projects, users and history in
Oracle 19c or later. Start it with the `oracle` profile and your schema's URL, user and password. It makes the
tables itself on first start, from Oracle versions of all its migration scripts (`db/oracle` in the source). The
built-in database stays the default, so nothing changes unless you choose Oracle.

**Move an existing install to Oracle.** Run SpecForge once with `--specforge.copy-from.url` pointing at the old
database (the built-in one, or PostgreSQL). It copies every project, user, role, approval, version and audit entry
into Oracle in one transaction, prints the row counts, and stops. If anything fails, Oracle is left as it was, and
the old database is never changed.

See the README's "Oracle" section for the commands. SpecForge's whole test suite has been run on Oracle 23ai and 21c.
