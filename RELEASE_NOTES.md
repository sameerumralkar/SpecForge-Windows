## What's new in 1.4.0

**LDAP sign-in has been removed.** People sign in with a SpecForge account, or with Bitbucket where it's turned on.

If anyone signed in with LDAP before:
- On first start, 1.4.0 turns them into SpecForge accounts. Their roles and change history are kept.
- They have no password yet, so they can't sign in until an admin gives them one. Under
  **Administration → Users** they're marked **No password yet**: edit each one to set a password, and they choose
  their own at first sign-in.
- Old `specforge.auth.ldap` settings are ignored and can be deleted.

For the features added in 1.3 (endpoint dependencies, enrich from your own APIs, code libraries), see the
[1.3.0 release](../v1.3.0).
