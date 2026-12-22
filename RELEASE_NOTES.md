## What's new in 1.10.1

**New colours, light or dark.** SpecForge has its own look, "Hunter & Brass": a near-black green top bar with a
brass accent, green buttons and links, and a parchment page.

- **Help** (?) → **Colours** chooses **Light**, **Dark** or **Match this computer** (the default, which follows
  your computer's light or dark setting). The choice is remembered in each browser.
- In dark colours the code editors and comparisons are dark too.
- The top bar reads **SpecForge**.
- HTTP method chips no longer use green, so a method never looks like a button: GET is teal, POST blue, PUT orange,
  PATCH violet, DELETE red, and an async SEND brass.

**Draft a canonical field from one discovered field.** A discovered field's page (Discover → Discovered fields)
has a **Draft canonical field** button, as Duplicate candidates has for a group.

- The draft starts from the field's type, lengths, pattern, allowed values and description, and records a proposed
  mapping to the field. Both wait for approval; the discovered field is never changed.
- If a canonical field of the proposed name already exists, no new one is made: the field is proposed as mapping to
  it, and the draft says so.
- It needs **Edit the canonical registry**, and isn't offered for a field the last scan no longer found.
