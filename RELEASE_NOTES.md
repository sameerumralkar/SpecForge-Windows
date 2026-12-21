## What's new in 1.10.0

**Upload repositories from your computer.** Discover → Repositories → **Add repository** has a third choice,
**Upload from this computer**, beside a Git URL and a folder on the server.

- **Choose a folder…** on your computer, or **Choose a .zip…**, then **Add, upload and scan**. The files are copied to
  the SpecForge server and a scan starts.
- In a chosen folder, the folders scans never read (build output, dependencies, tests, `.git`) are left out before
  anything is sent, and the dialog shows how many files and how much will go.
- The **upload button** on the repository's row sends a newer copy and scans again, so the scan's changes show what
  changed since the last upload. A failed upload leaves the previous files as they were.
- The files are kept only on the SpecForge server, in its repository workspace (`data/repositories/uploads/`), and
  are only read: nothing in them is run, and they aren't sent anywhere else. Archive paths that would land outside
  the repository's folder are refused.
- An upload can be up to 500 MB unpacked (the new setting `specforge.intel.upload-max-bytes`) and 50,000 files; files
  larger than a scan reads (2 MB) are left out, and the upload says so.
- Uploading needs **Manage and scan repositories**, like adding any repository, and each upload is recorded in the
  audit log.
- If SpecForge is behind a reverse proxy, the proxy's request size limit (nginx: `client_max_body_size`, 1 MB by
  default) must allow the uploads.

**Lineage and impact follow canonical fields into projects.**

- Lineage shows each project field inventory entry copied from a canonical field, with the version copied and
  whether the project changed it since, and can start from such an entry (**Lineage** in its Canonical tag's menu).
- Lineage stops at the entry: a field inventory entry is copied into the project's objects by value, and which objects
  took it isn't recorded, so SpecForge doesn't guess from field names. The page says so.
- The impact of a new canonical field version lists every project's copy, compared with the version it holds.
