## What's new in 1.10.2

**Lighter colours: "Linen & Leaf".** The light colours are lighter than in 1.10.1: a cream top bar with a brass
underline on the current section, leaf-green buttons and links, a warm off-white page, and a light home page banner.
**Help** (?) → **Colours** still offers **Light**, **Dark** and **Match this computer**; the dark colours are
unchanged.

**Scans log every step, so a failing scan shows why.**

- In **Administration → Logs**, a scan's entries are marked `scan-` and the first eight characters of its id. They
  show what the scan reads (the repository without any user name or password, branch, include and exclude paths),
  the files it will read, progress every 15 seconds, files it can't read or that take more than 2 seconds, and how
  it ended.
- For Git: which credentials are used (the kind and user name, never the token), the timeout, the proxy and
  certificates Java will use, whether the host name resolves, each Git step, and the commit fetched.
- When Git fails, the log lists every cause, and both the log and the scan's message give a **Likely cause**: a
  certificate Java doesn't trust (a company certificate authority), a host name that doesn't resolve, a timeout or
  refused connection (usually a proxy or firewall), a proxy that wants a login, refused credentials, no permission, a
  repository that wasn't found, or a branch that doesn't exist.
- A scan that reaches the file limit (`specforge.intel.max-files`) now says so, instead of reading fewer files without
  a word.
- **Detailed logging** adds a line for every file and Git's quicker steps.
- SpecForge fetches Git itself, inside Java: it doesn't use `git config` or the computer's proxy settings. Give Java
  the settings in the `JAVA_TOOL_OPTIONS` environment variable before starting SpecForge, for example
  `set JAVA_TOOL_OPTIONS=-Dhttps.proxyHost=proxy.corp -Dhttps.proxyPort=8080` for a proxy, or
  `-Djavax.net.ssl.trustStore=C:\certs\company.jks -Djavax.net.ssl.trustStorePassword=<password>` for a company
  certificate authority. The user guide's "When a scan fails" explains it.
