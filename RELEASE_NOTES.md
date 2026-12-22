## What's new in 1.11.2

**Better troubleshooting: trace every call, audit every change.**

- **Logging detail** (Administration → Logs) replaces the Detailed logging switch: **Normal**, **Detailed**, or
  **Trace every call**, until the next restart.
- **Trace every call** logs each call into every controller and service, nested under the call that made it, with
  how long it took: filter on a request id to follow one request through every service it used, and see where it
  failed or was slow. Arguments appear only as ids, numbers, choices and short names (other text by its length,
  objects by their type); passwords, tokens, request bodies and file contents are never logged.
- **Detailed** also says which service refused or failed a request.
- **Slow calls** (a second or more) are always logged with where the time went (`specforge.trace.slow-ms`).
- **Every change is audited:** each change made through SpecForge gets an audit record (**API_CHANGE**): who, when, the
  call and the operation behind it. Bodies, reads and refused changes aren't recorded, and a change that records its
  own event isn't recorded twice. Turn it off with `specforge.audit.all-changes: false`. The audit log grows faster
  than before: one entry per change someone makes.
