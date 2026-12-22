## What's new in 1.11.0

**Error codes named Application code + Repository + Error code.**

- **Prefixes:** Administration → Applications and repositories has an **Error code prefix** for each application and
  repository (2 to 10 letters or digits, e.g. PAY, SGQR). Each API answers with its codes named after where it
  belongs: `PAY-SGQR-E1001`. The code itself is kept once (`E1001`), so the same rule has a full code in each API.
- **A code for each basic rule of a field:** in a field's constraints, **Error code for each rule** gives required,
  too short, too long, pattern, below minimum, above maximum, not an allowed value and format each their own code,
  used wherever the field is. **Propose codes** makes the missing ones, numbered after the project's validation codes,
  and reuses a code that already says the same thing.
- Other rules, and the codes they fail with, stay in each API's processing rules (Validate checks, or codes on any step).
- **Error code mapping** (a project's left menu): every code each API can answer with, as a full code, and why: a
  field rule, a code on a field, a processing rule or a Validate check. Filter it, download it as CSV, and see which
  APIs lack a prefix.
- The specs show each operation's full codes (`x-error-codes`, with `baseCode`) and each field's rule codes
  (`x-validation-errors`). In the generated code, each rule's annotation carries its code and a failure answers with
  the API's full code.

**Text in six languages:** English, Thai, Bahasa Indonesia, Malay, Chinese (Simplified) and Vietnamese.

- Error messages and descriptions, a new field **Label** (a display name beside the name in code) and field
  descriptions, and Validate check messages can be given in each language. Each shows how many are done.
- Translations are typed in by people: SpecForge never sends text to a translation service.
- The specs carry them (a field's label as `title`, `x-translations`, and each error code's `messages`). Generated
  code answers each error in the caller's language, from `Accept-Language`, else in English.

**Duplicate candidates as a tree.** The proposed names come a page at a time, with search; open a name to see its
repositories, and a repository to see its fields. Only what you open is loaded, and the groups are worked out once
on the server, so the page opens quickly however many there are.

**The semantic analysis runs only when you choose Run analysis.** Scans no longer start it. Field similarity,
Object similarity, Duplicate candidates and the workbench show the stored results, and say which repositories have
changed since the last analysis. To run it after every scan as before, set `specforge.intel.analyse-after-scan: true`.

**Database:** two new migrations (V26 and V27) add columns only; they run by themselves when SpecForge starts.
