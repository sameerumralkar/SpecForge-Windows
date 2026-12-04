## What's new in 1.2.0

- **Database design**: tables, columns, keys, links between tables, indexes and views. **Create from objects**
  drafts the tables from the objects your Persist rules save. You also get an ER diagram, and DDL for
  PostgreSQL, Oracle, MySQL and MariaDB. The generated code uses the designed tables and gets a Flyway migration.
- **Flows**: one sequence diagram across several APIs, such as the SGQR QR payment journey. Start one from a
  capability; the messages one API publishes are linked to the API that receives them.
- **Versions**: every capability, endpoint, object, field, error code, table and view has a version number,
  with its history and what changed in each version.
- **Capabilities**: Channel, Segment and Entity on every level (L1 to L8), picked from lists admins keep.
- **Endpoints**: Application and Repository drop-downs, picked from lists admins keep.
- **Generated value classes**: a class-name suffix (e.g. `OrderVO`), their package, and classes or Java records.
- **Sign-in, roles and four-eyes approval** are in SpecForge for teams (the Linux portable bundle and the
  server editions). This desktop app is for one person, so there is no sign-in and no approval.
