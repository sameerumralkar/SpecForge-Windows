## What's new in 1.7.1

**Copying a database into PostgreSQL works with every database.** SpecForge's copy mode
(`--specforge.copy-from.url`) stopped with "column ... is of type uuid but expression is of type character varying"
when the database being copied had an empty reference: a field that holds no object, or a change without a working
copy, which almost every database has. Nothing was copied and both databases were left as they were. Such copies
now work. Copying into Oracle or H2 was not affected.

**Semantic analysis of large repositories.** When many objects share a field name (hundreds of entities that each
have a `status` or `quantity`), the analysis compared every pair and kept every match, which could run SpecForge out
of memory. Each field now keeps its 25 strongest matches. Such fields still form one group with one proposed name,
and repositories of ordinary size get the same results as before.

Upgrading from 1.7.0 needs no database update.

## What's new in 1.7.0

**Repository intelligence and standardization.** **Repositories** in the top bar reads your existing code and API
definitions and helps you agree a standard set of fields and objects, then reuse it in new APIs.

- **Scan repositories**: local folders, or Git over HTTPS with a branch. SpecForge detects the technologies, and reads
  Java and Spring, OpenAPI and Swagger, and JSON Schema. Files in other technologies are listed as found but not
  read. Nothing in a repository is run. Rescans pick up new, changed and removed objects and fields, and every
  change is kept.
- **Discovered objects and fields**: searchable inventories. Each item is traced to its repository, commit, file and
  line.
- **Semantic analysis**: finds fields and objects that probably mean the same thing across repositories (`customerId`,
  `custId`, `customerIdentifier`). Each match comes with its evidence, its conflicts and a confidence. Names alone
  never make a match, and nothing is merged automatically. You review the matches in the **review workbench**, and a
  rejected match stays rejected until its source changes.
- **Canonical registry**: business domains, canonical fields and canonical objects, versioned. Every version is
  approved by someone else when four-eyes approval is on, and an approved version never changes.
- **Canonical object selector**: adds an approved canonical object to a project as the project's own objects, pinned
  to its version. The OpenAPI specification and generated code stand alone, and you're told when a newer version is
  approved.
- **Lineage**: from repository to file, object and field, then canonical field and object, then specification and
  endpoint. Only recorded links are shown; proposed mappings are marked as not reviewed.
- **Impact analysis**: what a new canonical version, a repository change or a specification change request affects.
  Each endpoint gets a verdict for its direction (request or response): Additive, Compatible, Potentially breaking,
  Breaking or Unknown.
- **Dashboard**: repository, standardization and reuse figures, counted from the database.

New permissions: **View repository intelligence**, **Manage and scan repositories**, **Review
standardization**, **Edit the canonical registry** and **Approve canonical definitions**. They are given to Admin, SA Maker
and SA Checker as the user guide (section 23) describes. With sign-in on, local folders can only be scanned if they are
under a folder listed in `specforge.intel.local-roots`. Repository content is never sent outside SpecForge.
