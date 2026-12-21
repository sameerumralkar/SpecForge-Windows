## What's new in 1.9.0

**A simpler top bar.** The eleven buttons across the top are now four menus, one per area. The menu for the page
you're on is underlined.

| Menu | What's in it |
|---|---|
| **Design** | your projects (choose one to open it), all projects, the canonical object selector, and new projects |
| **Discover** (was *Repositories*) | repositories, scan history, discovered objects and fields, similarity, duplicates, the review workbench |
| **Shared Library** | the library's field inventory, object inventory and error codes, and the canonical fields, objects, domains, versions and approval queue |
| **Insights** | the dashboard, capability map, reports, lineage and impact analysis |

- **Changes**, **Help** (the user guide and the field tips switch) and your account (with Administration) are on the
  right.
- A project's **Preview** and **Generate** are now under its name, at the top of its left menu.
- The left menu on the Discover, Shared Library and Insights pages lists only that area's pages.

**Canonical definitions in the Shared Library.**

- Every canonical field and object is listed in the Shared Library with its status (draft, waiting for approval,
  approved, superseded). They are read from the canonical registry, not copied, so approval works as before and an
  approved version still never changes. The library overview counts them, and how many are approved.
- **Add from library…** in a project has **Canonical objects** and **Canonical fields** tabs. Only approved versions
  can be chosen; the others are listed, greyed out, with the reason. If one item can't be copied, the dialog says why
  and copies the rest.
- **Canonical fields can now be used in a project's field inventory**, as canonical objects already could:
  - the approved version is copied in and stays linked to it, with a **Canonical v1** tag that also says when the
    project changed the copy or a newer version was approved;
  - from the tag: open the canonical field, **Update** to the newer version (it warns before replacing the project's
    changes), or **Unlink** it;
  - a project field of the same name that isn't a copy is never taken for the canonical one: the copy is refused
    until that field is renamed or removed;
  - the link is kept in exports and working copies, and the canonical field's **Used in** tab lists the projects.
- Browsing the canonical definitions now needs only permission to view projects. Their mappings to discovered
  fields and objects, lineage and impact still need permission to view repository intelligence.

The database is updated automatically when SpecForge starts (one new migration, V25, which adds the canonical link
to field inventory entries).

## Also fixed

- A repository scan and its repository are now updated together, so a finished scan no longer shows on a repository
  that still says it is scanning.
