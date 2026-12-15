## What's new in 1.6.0

**Logging, to find out what went wrong.** SpecForge now logs what it does, to its console and to `logs/specforge.log`
in its data folder (`~/.specforge` on this computer). A new file starts at 20 MB, and files are kept for 14 days. The log records:

- every API call, with who made it, how long it took and a request id;
- sign-ins (failed ones and lockouts too), sign-outs, password changes, and the administration of users, roles,
  channels, segments, entities, applications and repositories. This is the audit log, now in the log file too;
- what each feature did: code and spec downloads, bundles, imports, approvals, library copies, database design,
  Bitbucket calls;
- errors, with their stack traces.

Passwords, tokens and request bodies are never logged.

When something goes wrong, the message in SpecForge ends with **Reference: 3f2a9c1b**. **Administration → Logs** (for
Admin) finds that request: filter by level, text or request, follow it live, download the file, or switch on
detailed logging until the next restart.
