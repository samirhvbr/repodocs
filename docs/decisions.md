# Decisions (ADR log)

> **Status:** `ACTIVE` · The single, chronological record of decisions taken in
> this repository. Format: Architecture Decision Record.

An ADR records a decision **and the reason it was taken**, so that the next
session does not re-litigate it. A how-to does not argue direction — it links
the ADR.

Numbering is sequential and never reused. A superseded ADR is not deleted: its
status changes to `SUPERSEDED` and it names the ADR that replaced it.

---

## ADR-001 — repodocs is the fleet's documentation standard

**Status:** `ACCEPTED` · 02/09/2026

**Context.** `BLUE3-INTRANET/docs/CONVENCAO-DOCUMENTACAO.md` (157 lines,
written 29/08/2026) already declared itself *"single source, applies to every
repository in the fleet"*. Its own §7 admitted the awkwardness: the source of a
fleet-wide norm was a path inside one product repository. A rule that lives
inside one repo is invisible to whoever opens another — which is the same
failure the document itself was written to prevent.

**Decision.** `samirhvbr/repodocs` is the home of the fleet documentation
standard. The norm lives at [`docs/conventions.md`](conventions.md), in English.
Each repository points here from its `.continue/README.md`.
`BLUE3-INTRANET/docs/CONVENCAO-DOCUMENTACAO.md` becomes a pointer to this file.

**Consequences.** There is one place to change the norm and many places that
reference it. Retrofitting the pointer into the sibling repositories is a
separate, explicit pass — it has not been done yet, so until then two copies of
the norm exist and **this one is the source.**

---

## ADR-002 — `version.md` is the sole authority on the version

**Status:** `ACCEPTED` · 02/09/2026 · **Amended by
[ADR-012](#adr-012--the-version-is-the-first-semver-in-versionmd) (02/09/2026)**
— the authority stands; the claim that the file is "a bare `X.Y.Z` string and
nothing else" was measured false for a third of the fleet and was corrected.

**Context.** 63 repositories carry a `version.md`; one carries a `VERSION`. The
file is git-tracked so the bump travels inside the commit, which an environment
variable cannot do when `.env` is excluded from the deploy.

**Decision.** `version.md` at the root is the single authority.
*(As originally written this ADR also required the file to be a bare `X.Y.Z`
string. ADR-012 replaced that with the first-semver rule.)* An environment variable may exist only as a fallback when the file is
absent, and no document may describe it as the authority.

**Consequences.** Settles the live contradiction in `BLUE3-INTRANET`, where the
`README.md` said `version.md` had been removed in favour of `APP_VERSION` while
the file existed and `CLAUDE.md` called it authoritative. See
[versioning.md](versioning.md).

---

## ADR-003 — commit format `X.Y.Z - description`

**Status:** `ACCEPTED` · 02/09/2026 · **Language clause superseded by
[ADR-014](#adr-014--everything-in-a-repository-is-english-us-commit-messages-included)
(03/09/2026)** — the shape stands, the Portuguese requirement does not.

**Context.** The format is already normative and identical in EOP,
SHVIA-DESKTOP, SHVIA-SITE, SHVIA-WEB and BLUE3-INTRANET, and all five explicitly
ban Conventional Commits prefixes.

**Decision.** The subject is `X.Y.Z - description`. The version comes
from `version.md`, bumped in the same commit. *(As originally written the
description had to be in Portuguese; ADR-014 made it English.)* `feat:`/`fix:`/`chore:` and vague
comments are rejected. Several commits may share one version; only the first
bumps.

**Consequences.** The version, not a type prefix, is what makes `git log`
searchable across the fleet. Enforced mechanically by
[`tools/git-hooks/commit-msg`](../tools/git-hooks/commit-msg).

---

## ADR-004 — `.continue/` is the queue, `docs/` is the record, `CHANGELOG.md` is the history

**Status:** `ACCEPTED` · 02/09/2026 · Inherited from the 29/08/2026 convention ·
**Amended by [ADR-021](#adr-021--the-queue-empties-by-production-and-by-nothing-else) (07/09/2026)**
— the trigger stands and is now the *only* exit condition; *"detail never lives
in the queue"* was measured to authorise deleting unbuilt work, and is bounded to
detail about something that already exists · **and by
[ADR-022](#adr-022--the-queue-is-written-in-the-language-it-is-thought-in)** —
the queue is written in the author's language and becomes English on the way out

**Context.** A folder named `.continue/` carries the implicit claim "this still
needs doing". Finished documents left there produced confident wrong readings in
WCUP, ONLINE and INTRANET.

**Decision.** Three tiers with one trigger: a document moves from the queue to
the record **the moment it describes something that already exists**. A finished
item leaves the queue. An emptied queue keeps a `README.md` saying where its
contents went. In a contradiction between queue and record, the record wins.

**Consequences.** Both folders stay git-tracked on purpose. Detail never lives
in the queue — one line and a pointer. See
[conventions.md §1–§2](conventions.md#1-continue-is-the-queue--docs-is-what-has-been-produced).

*(Read as written, that last sentence says a long specification of unbuilt work
does not belong in the queue, which is the opposite of what the queue is for. An
agent reached exactly that conclusion on 07/09/2026 and emptied a new project's
queue. It is bounded by
[ADR-021](#adr-021--the-queue-empties-by-production-and-by-nothing-else): it
governs detail about something that **already exists**, and nothing else.)*

---

## ADR-005 — documentation in English from 02/09/2026

**Status:** `ACCEPTED` · 02/09/2026 · **Bounded to the fleet by**
[ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win)

**Context.** The repositories are readable by collaborators and tooling that do
not read Portuguese. The rule is the owner's personal preference for his own
projects, recorded in `~/.claude/CLAUDE.md`; it is not a security or compliance
requirement.

**Decision.** Every new document, and every edit to an existing one, inside a
repository that goes to GitHub is written in English. Nothing is rewritten
merely because of this rule: an old Portuguese document stays Portuguese until
it is touched again.

**Carve-outs:** originally three, then two after
[ADR-010](#adr-010--nothing-bilingual-license-is-the-plain-english-mit-text)
removed `LICENSE`, and **one** after
[ADR-014](#adr-014--everything-in-a-repository-is-english-us-commit-messages-included)
removed commit messages. What remains is end-user-facing strings — product i18n
for a Brazilian audience.

**Consequences.** For a transition period a repository holds documents in both
languages. That is expected and is not a defect — what is not allowed is one
*document* in two languages, whether inside a single file or as a
`README.md` + `README_br.md` pair (ADR-010).

---

## ADR-006 — `LICENSE` and `NOTICE` without extension; MIT

**Status:** `ACCEPTED` · 02/09/2026 · **The bilingual half is `SUPERSEDED` by
[ADR-010](#adr-010--nothing-bilingual-license-is-the-plain-english-mit-text)
(02/09/2026).** The extensionless naming, the MIT choice, the copyright holder
and the NOTICE-agrees-with-LICENSE rule all stand.

**Context.** The fleet carries 41 `LICENSE` files against 1 `LICENSE.md`, and 11
`NOTICE` against zero `NOTICE.md`. GitHub's detector recognises both spellings,
so the choice is convention, not capability. Fourteen repositories share a
byte-identical MIT text presented bilingually PT-then-EN.

**Decision.** `LICENSE` and `NOTICE`, no extension. MIT,
`Copyright (c) 2026 Samir Hanna Verza`. **`NOTICE` must never contradict
`LICENSE`** about the license or the copyright holder.

*(As originally written this ADR also specified the bilingual PT-then-EN
presentation, to stay byte-identical to the fleet's fourteen copies. ADR-010
reversed that part.)*

**Measured cost (02/09/2026).** GitHub's license detector reports `Other`, not
`MIT License`, for every repository carrying the bilingual text — this one,
SHVIA-WEB, SHVIA-SITE, BLUE3-AI-LOGIN. Control: `skill-LOOP`, which carries the
plain English MIT, is detected as `MIT License`. The detector compares the whole
file against a template and the Portuguese half drops the similarity below its
threshold. The license *is* MIT regardless; what is lost is the sidebar badge and
API-level detectability. **This measurement is what ADR-010 acted on**, the same
day.

**Consequences.** Settles the live contradiction in SHVIA-WEB, whose `LICENSE`
says MIT under a personal copyright while its `NOTICE` says
*"Copyright (c) Blue3. Proprietary software"*. Those cannot both be true; this
repository's `NOTICE` agrees with its `LICENSE`. Those cannot both be true.

---

## ADR-007 — `CLAUDE.md` and `AGENTS.md` are twin files, identical below the H1

**Status:** `ACCEPTED` · 02/09/2026

**Context.** Three shapes exist in the fleet: BLUE3-INTRANET symlinks
`AGENTS.md` to `CLAUDE.md`; EOP and SHVIA-DESKTOP keep twin real files with a
mirroring comment; SHVIA-WEB let them diverge into different roles (strict rules
vs. full stack guide).

**Decision.** Twin **real files**, byte-identical below the H1, each carrying an
HTML comment stating the mirroring contract. Only the H1 differs.

**Consequences.** A symlink is smaller but does not survive a Windows checkout
and is not followed by every tool that reads `AGENTS.md`. The cost is that an
edit must be applied twice; the mirroring comment says so, and the check is one
`diff`. SHVIA-WEB's deliberate divergence stays valid for a repository large
enough to need two documents — but then the split is a decision to record, not a
drift to discover.

---

## ADR-008 — every prescriptive document declares its status

**Status:** `ACCEPTED` · 02/09/2026 · Inherited from BLUE3-INTRANET

**Context.** An entire design system sat in INTRANET's queue with
`Status: NÃO ADOTADO` on its first line. The tag is what stopped it from being
implemented. Documents without one were read as current and followed.

**Decision.** Every document that prescribes something — architecture, design,
API, schema, security, process — declares its status on one line at the top:
`ACTIVE` · `HISTORICAL` · `PROPOSED` · `DEPRECATED` · `NOT ADOPTED`.

**Consequences.** A document with no declaration is read as `ACTIVE` by default,
which is precisely the failure mode. When the state changes, the **filename**
changes with it as well — `DESIGN_SYSTEM_NAO_ADOTADO.md` warns before anyone
invests the reading.

---

## ADR-009 — no CI workflow in this repository

**Status:** `ACCEPTED` · 02/09/2026 · **Narrowed by
[ADR-013](#adr-013--a-release-workflow-is-not-a-ci-workflow) (02/09/2026)** —
this bans a **build/test** workflow, not every workflow.

**Context.** repodocs holds documentation, two shell hooks and a template
skeleton. There is nothing to compile and no suite to run.

**Decision.** `.github/` carries `CODEOWNERS` and `dependabot.yml` only. The
mechanical checks that matter here — commit format and version monotonicity —
run in `tools/git-hooks/`, at the moment they can still prevent the mistake.

**Consequences.** No build badge. A red CI on a documentation repository teaches
people to ignore CI, and an ignored check is worse than an absent one. If a
docs-lint is ever written for this fleet, it enters as a `pre-commit` hook first
and a workflow second — the EOP topology, where each of the three hooks exists
because the other two cannot reach its moment.

---

## ADR-010 — nothing bilingual; `LICENSE` is the plain English MIT text

**Status:** `ACCEPTED` · 02/09/2026 · Supersedes the bilingual clause of
[ADR-006](#adr-006--license-and-notice-without-extension-mit) and revises the
carve-out list of [ADR-005](#adr-005--documentation-in-english-from-02092026)

**Context.** ADR-006 kept `LICENSE` bilingual — Portuguese text, then English —
so that the file would stay byte-identical across the fourteen repositories that
already carried it. The measurement recorded in ADR-006 showed what that costs:
GitHub reports `licenseInfo: Other`, not `MIT License`, for every one of them,
because its detector compares the whole file against a template and the
Portuguese half drops the similarity below the threshold. The control was
`skill-LOOP`, whose plain English MIT **is** detected.

The owner's decision, on being shown the measurement: **no bilingual anything.**

**Decision.** `LICENSE` carries the plain English MIT text, byte-identical to
the canonical one. No PT/EN presentation in a single file, and no translated
companion — a `README_br.md` beside a `README.md` is not the pattern either.

The English documentation rule (ADR-005) now has **two** carve-outs, not three:
commit messages and end-user-facing strings. `LICENSE` is no longer one.

**Consequences.** GitHub detects the license again, which is the point — the
sidebar badge and API-level detectability come back. The cost is that this
repository's `LICENSE` is **no longer byte-identical to the fleet's fourteen
other copies**; it is byte-identical to the canonical MIT instead. That
divergence is the correct direction and is expected to be closed by replacing
the bilingual copies, not by reverting this.

Retrofitting the English `LICENSE` into the sibling repositories is part of the
same pass as [ADR-001](#adr-001--repodocs-is-the-fleets-documentation-standard);
it has not been done, and it is the owner's to schedule.

A translated pair is rejected for the same reason a copied norm is: two
documents saying the same thing drift, and one of them becomes wrong in silence.
BLUE3-INTRANET's `README.md`/`README_br.md` pair is the worked example, at 374
lines against 259.

---

## ADR-011 — every version gets a tag named after it and a published Release

**Status:** `ACCEPTED` · 02/09/2026

**Context.** Measured across the fleet on 02/09/2026, in a full census of 52
repositories carrying a `version.md`:

- **50 of 52 have zero published Releases.**
- **47 of 52 have zero version tags.**
- **~2,764 distinct version numbers** exist across the fleet's histories.
  EOP (827) and SHVIA-WEB (764) alone are over half of them.

Every repository versions its commits — `2.110.161 - …` — but GitHub never
infers a version from a commit subject, so those pages say *"No releases
published"* and `git diff 2.110.160..2.110.161` fails because neither name
exists as a ref.

**Five repositories already do this, and all five use a `v` prefix:**
`SSHVTERM-DESKTOP` (22 tags, **17 published Releases**, titled `ShvTerm v0.5.41`),
`brasileirao-a-2026` (17 tags), `blue3-wcup-2026` (3), `blue3-f1` (1), and the
colleague-owned `docsys_blue3` (19 tags, 18 Releases — outside this fleet).

> ⚠️ **A first pass of this ADR said "zero published Releases and three tags
> between all of them".** That was written from a partial scan — the local
> `~/x` walk plus the BLUE3-ISP org — and it missed `SSHVTERM-DESKTOP` entirely.
> The real numbers are above. Corrected in `1.2.1`, from the full census.

Two repositories carried the gap **in writing**, in their own `version.md`:
`blue3-f1` — *"Ao publicar, taggear `v0.3.0`"* — and `brasileirao-a-2026` —
*"⚠️ Sem tag `v0.16.0` no git. As tags param em `v0.15.0`."* Known debt, not a
new idea.

**Decision.** Every version in `version.md` gets a git tag **named exactly as
the file holds it — no `v` prefix** — and a GitHub Release on that tag, titled
with the same string, whose notes are the `CHANGELOG.md` section for that
version. The whole history is backfilled, not just new versions.

Two owners, both guarding on *"does this tag already exist?"*, so whichever runs
first wins and the other is a no-op:
`.github/workflows/release.yml` on every push that touches `version.md`, and the
COMMITTER skill right after its own push succeeds. Both call the same
`tools/release.sh`.

**The authority is the remote, never the working tree** — stated by the owner as
*"o version.md do GitHub = Releases do GitHub"*. `release.sh` reads `version.md`
from a freshly resolved `origin/<default branch>` and tags that exact commit. A
local file that disagrees produces a note, not a different Release.

**Implementation correction, 29/10/2026 (1.19.8):** the original fallback to local
`HEAD` could select unpublished topic work when the tracking default was missing.
The helper now refreshes and resolves the remote default before selecting a version,
including in CI, and stops if it cannot. The remote-authority decision is unchanged.

This is what makes the PR flow work with nothing to remember: a branch at
`1.3.25` publishes nothing while it is a branch; the merge pushes `version.md`
to the default branch, the workflow fires, and the Release becomes `1.3.25`.

It also fixes a real class of error rather than a hypothetical one. Measured the
same day: `sshvterm-desktop` held `1.3.19` locally against `1.2.80` on the
remote (8 unpushed commits), and `shvia-web` held `2.110.154` against
`2.110.161`. Publishing from the working tree would have tagged commits GitHub
does not have.

**Consequences.** `git diff <old>..<new>` works across the whole history, and a
bad deploy has a ref to roll back to.

The `v`-less form **diverges from the 43 `v*` tags the five repositories above
already carry**, and the owner confirmed it after being shown that number: bare
tags everywhere, including in those five. The accepted consequence is stated
plainly, because it is real — `SSHVTERM-DESKTOP` will hold `v0.5.41` with its
published Release *"ShvTerm v0.5.41"* **alongside** a new bare `0.5.41`: the same
version reachable under two names. Old tags are not deleted, because deleting
them would orphan 17 Releases that already exist and that people may have
linked.

What is corrected instead are the two `version.md` files whose text instructs
the `v` form — a document contradicting the artefact is the defect, not the old
tag.

Neither owner ever decides a version: both copy a number the agent already
wrote, which is what leaves COMMITTER's inviolable *"nunca bumpa versão"* rule
(its own ADR-002) untouched.

The backfill is roughly **2,764 Releases** fleet-wide and is **hard to undo** —
deleting them costs the same volume of API calls again. The mitigation is a
dry-run printed and read per repository before anything is published, plus a
script that is idempotent and resumable. That was the accepted cost, not an
oversight.

---

## ADR-012 — the version is the first semver in `version.md`

**Status:** `ACCEPTED` · 02/09/2026 · Amends
[ADR-002](#adr-002--versionmd-is-the-sole-authority-on-the-version)

**Context.** ADR-002 stated that `version.md` is *"a bare `X.Y.Z` string and
nothing else"*. Measured, that is true of EOP, SHVIA-WEB, repodocs,
`blue3-site-front`, `online` and `blue3-ndrive-server` — and **false** for nine
BLUE3-ISP repositories and for skill-COMMITTER itself, whose `version.md` is a
full markdown document opening with `**Versão atual:** ` and a backticked
number, followed by the versioning convention and an embedded changelog.
`blue3-intranet-mobile` holds two lines: `2.1.9`, then `api_min: 0.1.0`.

Those repositories already document the real rule — *"quem precisar exibir ou
reportar a versão extrai o primeiro número semver (`X.Y.Z`) encontrado aqui"* —
and `config/app.php` has implemented it all along with
`preg_match('/\d+\.\d+\.\d+/')`.

**Decision.** **The version is the first semver in `version.md`**, whatever the
file's shape. Every reader — the app, the hooks, `tools/release.sh`, the
workflow, the COMMITTER skill — uses that one rule. A new repository uses the
bare form because it is the simplest thing satisfying it; an existing file is
**not** reshaped, because the rule already reads it and rewriting it would change
nothing.

**Consequences.** The norm stops being false for a third of the fleet. This is
the second time this repository has published a rule that the fleet contradicted
— the first was the bilingual `LICENSE` costing the MIT badge (ADR-010). Both
were caught by measuring rather than by re-reading, which is the argument for
measuring before writing a norm, not after.

---

## ADR-013 — a release workflow is not a CI workflow

**Status:** `ACCEPTED` · 02/09/2026 · Narrows
[ADR-009](#adr-009--no-ci-workflow-in-this-repository)

**Context.** ADR-009 said there is no workflow here, reasoning that nothing
compiles and no suite runs, and that *"a red CI on a documentation repository
teaches people to ignore CI"*. ADR-011 then required a workflow to publish
Releases.

**Decision.** ADR-009 bans a **build/test** workflow. A workflow that *publishes*
is a different thing and is allowed. `.github/workflows/release.yml` exists here
and in the skeleton.

**Consequences.** The distinction holds because of what a failure means. A red
test workflow on a docs repo is noise, and noise trains people to ignore the
signal. The release workflow is silent in its normal case — the tag for the
current version almost always already exists, so it exits clean — and when it
does fail it means a Release is genuinely missing, which is worth a red mark.

It also **never fails a push**: no `version.md`, no `tools/release.sh`, no
parseable version — all exit 0 with a notice. A guard that blocks work when it
cannot measure is a guard that gets switched off, which is the same reasoning
already written into `pre-push`.

---

## ADR-014 — everything in a repository is English (US), commit messages included

**Status:** `ACCEPTED` · 03/09/2026 · Supersedes the language clause of
[ADR-003](#adr-003--commit-format-xyz---description) and narrows
[ADR-005](#adr-005--documentation-in-english-from-02092026) to a single carve-out ·
**Bounded to the fleet by**
[ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win) ·
**Amended by [ADR-020](#adr-020--the-blue3-internal-repositories-are-written-in-portuguese)
and [ADR-022](#adr-022--the-queue-is-written-in-the-language-it-is-thought-in) (07/09/2026)**
— the rule stands; the carve-out count below is now three, not one

**Context.** ADR-005 put documentation in English but kept commit messages in
Portuguese, on the reasoning that the commit convention was a separate,
per-repo rule. The owner rejected that split on seeing it applied — the trigger
was a commit this very rollout had just written across the fleet:

> `1.0.1 - Regra de Releases no doc de agente: bump e Release sao um ato so`

*"precisamos documentar a regra de que commits tambem, tudo em ingles"* ·
*"todo commit em ingles, PR em ingles, issues em ingles, tudo ingles-US"*

The split does not survive contact with where a commit message is actually read.
It is not a private note: it shows up in `git log`, in `git blame`, in the diff
of a pull request, in the body of a Release, and in the changelog entry it was
copied from. That is precisely the surface ADR-005 wanted in English — the one a
collaborator or a tool that does not read Portuguese meets first.

**Decision.** **Everything in a repository, and in GitHub's interface around it,
is English (US).** Documents, commit messages, pull request titles and bodies,
issues, code comments, changelog entries, release notes.

**Exactly one carve-out remains:** end-user-facing strings — UI text,
transactional email, product copy. That is product i18n for a Brazilian
audience, and a Brazilian user does not read the repository.
*(Two more carve-outs were added on 07/09/2026: the Blue3 internal repositories,
Portuguese throughout — [ADR-020](#adr-020--the-blue3-internal-repositories-are-written-in-portuguese)
— and `.continue/` drafts, which are written in the author's language and become
English when the work is produced —
[ADR-022](#adr-022--the-queue-is-written-in-the-language-it-is-thought-in).)*

**Consequences.** Existing Portuguese commit messages stay as they are: history
is not rewritten, and the fleet's `git log` will read bilingual across the
03/09/2026 boundary. That is the same shape ADR-005 already accepted for
documents, and for the same reason — rewriting to satisfy a style rule costs
more than it buys.

**What enforces it, and what does not.** `tools/git-hooks/commit-msg` checks the
**shape** (`X.Y.Z - description`), rejects Conventional Commits prefixes and
rejects vague one-word messages — its reject list gained the English ones
(`cleanup`, `changes`, `tweak`, `stuff`, `refactor`) alongside the Portuguese
ones already there. It does **not** check the language, and deliberately so:
detecting language mechanically is guesswork, and a guard that fires on a false
positive is a guard that gets bypassed. The shape is mechanical; the language is
the norm's job and the author's.

**The `.committer.yml` skill follows.** Its fallback prompt asked the model for
a Portuguese message; leaving that would have made the automation contradict the
norm on every commit it wrote.

---

## ADR-015 — the default branch is `master`, never `main`

**Status:** `ACCEPTED` · 03/09/2026

**Context.** Census of the 51 fleet repositories on 03/09/2026: **43 on
`master`, 7 on `main`, 1 on `dev`**. The seven on `main` were not a decision —
they are repositories created after GitHub changed its own default, inheriting
whatever the button gave them.

The cost is uniformity, not correctness: git does not care. But every script,
runbook, hook and workflow that wants "the default branch" either hardcodes it
and is wrong for part of the fleet, or resolves it at runtime and carries a
fallback chain forever. `tools/release.sh` does the latter today, and it does so
**because** the fleet is mixed.

It already produced a real failure. `samirhvbr/samirhvbr` had GitHub's default at
`master`, only `master` on the remote, and a **stale local `origin/HEAD` still
pointing at `origin/main`**. The fleet sweep derived `main` from it, pushed
`HEAD:main`, and was refused — a failure that reads like permissions and is
actually a branch name.

**Decision.** **`master` is the default branch of every repository in this
fleet.** A repository created as `main` is renamed, using GitHub's rename (which
preserves open pull requests and redirects old links), and every existing clone
is repointed — including `git remote set-head origin -a`, the step people skip
and the one that caused the failure above.

A different branch is allowed **when it is a written decision**:
`blue3-intranet-ntheme` works on `dev` and says so in its own `version.md`. A
repository sitting on `main` because that is what the button did is not a
decision.

**Consequences.** Renaming a default branch is outward-facing: it changes clone
instructions, any CI config that names the branch, and any bookmark to a branch
URL. GitHub's rename covers PRs and redirects, but it does not fix collaborators'
local clones or a workflow file that hardcodes `main`. So the rename is
**suggested per repository, not swept** — the seven are listed for the owner to
schedule, not renamed on the strength of a convention.

This ADR is what lets the branch-resolution fallbacks in `tools/release.sh` be
deleted later. Until every repository is on `master`, they stay.

**A branch decision carries a workflow change with it.** `release.yml` originally
listed `branches: [master, main]`, which is not the same as "the default branch":
`blue3-intranet-ntheme` works on `dev`, so it **never fired there** — zero runs,
`version.md` at `0.1.3` with the Release stuck on `0.1.1`. The workflow now has
no branch filter and the job checks `github.ref_name` against the repository's
actual default branch. Whoever moves a repository to a non-standard branch
checks that its `release.yml` is the current one.

---

## ADR-016 — the agent commits, and a delivery is not delivered until it is

**Status:** `ACCEPTED` · 03/09/2026 · **Amended by [ADR-017](#adr-017--the-bump-clause-may-be-overridden-by-a-repository-in-writing)** · **Completed by [ADR-018](#adr-018--the-human-gate-is-a-refused-push-never-the-commit)** · Extends
[ADR-003](#adr-003--commit-format-xyz---description) from *how* a commit is
written to *who* writes it and *when*. The decision it reverses was never an ADR
here — it lived in the COMMITTER skill's own log, which is part of why it was
this hard to find and undo.

**Context.** Between 30/07/2026 and 03/09/2026 the agents in this fleet did not
commit. The COMMITTER skill existed to take that work off them: a
`.committer.yml` marker at a repository's root was the opt-in, a cron cycle read
the changelog entry the agent had left behind, built the `X.Y.Z - description`
subject from it, committed and pushed. The rollout put the marker in 43
repositories and a matching block into 42 `CLAUDE.md`/`AGENTS.md` files, and
that block said it plainly: *"commitar e pushar não é trabalho seu"*.

On 03/09/2026 the owner switched the skill off across the fleet — 35 markers
flipped to `enabled: false`, the sweep in `~/x/GIT/run.sh` now reporting `no-op:
kill-switch` for every repository it finds. The reasons are recorded where they
happened, per repository; the one that generalises is that automatic commits on
`master` stopped composing with agents that open pull requests.

That left a gap, and the gap is worse than what preceded the skill. The
delegation was written into the agent instructions of 42 repositories; switching
off the automation does not unwrite it. An agent reading those files still finds
"do not commit", the cycle that was supposed to follow no longer runs, and the
work stops in a dirty working tree that nothing is watching.

**Decision.** **The agent commits.** As the last step of the work it was asked
to do, in every repository of this fleet, with no automation downstream.

Four clauses, all of them normative:

1. **A delivery is not delivered until it is committed.** An agent does not
   report a task as finished before the commit exists. "Done" means the work is
   in `git log`, never that it is sitting uncommitted in a working tree.
2. **Every commit obeys the versioning rules** already in force — subject
   `X.Y.Z - description`, `version.md` bumped in the same commit, the
   `CHANGELOG.md` heading *is* the subject, no Conventional Commits prefix, no
   vague subject.
3. **English (US)**, as [ADR-014](#adr-014--everything-in-a-repository-is-english-us-commit-messages-included)
   already requires of every commit message.
4. **One subject per commit, and a large delivery is split into blocks.** When a
   description needs an "and" to be true, it is two commits. Splitting is the
   default for anything non-trivial, because the history is the documentation of
   how the work was done.

The normative text is [`versioning.md` §"Who commits, and when"](versioning.md#who-commits-and-when).
It reaches the fleet as the `COMMIT-RULE` marked echo in every `CLAUDE.md` and
`AGENTS.md`, the same mechanism [ADR-011](#adr-011--every-version-gets-a-tag-named-after-it-and-a-published-release)
uses for the Releases rule.

**Why an echo block and not a line in each repository's own prose.** Because the
COMMITTER rollout is the proof that the per-repo variant does not survive: it
put bespoke wording into 42 files, and when the decision behind that wording was
reversed there was no mechanical way to find and replace it. A delimited block
with a named source can be regenerated across the fleet in one pass, and it
carries the link back to the source so the next reader knows where to argue.

**Consequences.** The `PS — Commits: a skill COMMITTER cuida disso` block in the
fleet's agent files is now false and gets replaced by the `COMMIT-RULE` block in
the same pass. The markers themselves stay: they are kill-switches holding the
per-repository settings and the reasoning attached to them, and deleting them
would throw away the record of why each repository was configured the way it
was.

The cost is that agents spend tokens on commit messages again, which is the
expense COMMITTER was built to avoid. That trade was re-taken knowingly: the
saving was real but it bought a history nobody could steer, and a delivery whose
last step belonged to a cron job that ran up to 55 minutes later.

---

## ADR-017 — the bump clause may be overridden by a repository, in writing

**Status:** `ACCEPTED` · 03/09/2026 · Amends
[ADR-016](#adr-016--the-agent-commits-and-a-delivery-is-not-delivered-until-it-is) ·
**Extended 08/09/2026** — an override must reach **every commit of the delivery**,
and a placeholder must never arrive on the default branch (see *An override that
stamps late* below)

**Context.** ADR-016 shipped the `COMMIT-RULE` block into 147 agent files the day
it was accepted. The block states the bump as unconditional — *"the version taken
from `version.md` and bumped in the same commit"* — and the sweep that stamped it
did not read each repository's own commit prose first.

That was fine in 49 repositories and wrong in one. **SHVIA-WEB does not bump in
the commit, on purpose, since 29/08/2026.** Its agent writes the changelog entry
with a `## (versão no merge) - description` placeholder and the version is stamped
at merge by `scripts/versao-no-merge.sh --apply`, which reads the next number from
the remote. The reason is measured: **four `version.md` collisions in one day,
between four parallel sessions.** A worktree isolates a directory, not a number,
and SHVIA-WEB has twenty worktrees live — a shape no other repository here has.

So the block landed in that file next to a rule saying the opposite, and stayed
there for several hours. A session reading it found two instructions about the
same act and no way to tell which governed. It stopped and asked rather than
picking one, which is the correct outcome and also the proof of the defect: an
instruction that needs a human to adjudicate it is not an instruction.

**Decision.** **The bump is the one clause of `COMMIT-RULE` a repository may
override, and only in writing.** The repository's own documentation must state
the alternative and state why. Everything else in the block is unconditional: the
changelog entry first, the `X.Y.Z - description` subject, English (US), no
Conventional Commits prefixes, one subject per commit, and nothing reported as
finished before it is committed.

**Why the bump and nothing else.** Because the bump is the only clause whose
correctness depends on the repository's *shape* rather than on the norm. Twenty
parallel worktrees make in-commit bumping collide; one working tree does not.
Every other clause is about how a change is described and when it is recorded,
and none of that varies with how many worktrees a project has.

**Why "in writing" is the whole condition.** An undocumented override is not an
exception — it is a repository quietly disagreeing with the norm, and the next
session cannot tell the two apart. This is the same construction
[ADR-015](#adr-015--the-default-branch-is-master-never-main) uses for the default
branch: `blue3-intranet-ntheme` works on `dev` and *says so*, which makes it a
decision; a repository sitting on `main` because that is what the button did is
not one.

### An override that stamps late stamps every commit, or it is not an override

*(Added 08/09/2026, from what the one override in the fleet actually did.)*

An override moves **when** the version is decided. It does not move **whether**
every commit carries it. Both halves have to be said, because the second one is
what SHVIA-WEB's implementation lost:

```bash
TOPO="$(git log -1 --format=%s)"     # one commit
case "$TOPO" in
    '(versão no merge)'*) git commit -q --amend -m "$NOVA - $DESC" ;;
esac
```

`git log -1` is `HEAD`. The stamp fixed one subject, and
[ADR-016](#adr-016--the-agent-commits-and-a-delivery-is-not-delivered-until-it-is)
makes several the normal case: **splitting a delivery into blocks is the
default**, and the blocks share one version. Every block except the last went
into `master` with the literal placeholder `(versão no merge)` in its subject —
**26 of them by 08/09/2026**, the most recent from the previous day — and master
is not rewritten, so they are permanent.

**The interaction is the finding, and it is a fleet rule rather than one
repository's bug.** ADR-016 says split by default; ADR-017 says the version may
be stamped later; nothing said that the late stamp has to cover what the split
produced. Two decisions, each correct, whose product nobody had written down.

**So the clause gains a second half.** A repository that overrides the bump must
also, in the same mechanism:

1. **Stamp every commit of the delivery**, not the last one. The commits are
   still on a branch and have never been published, so rewriting their subjects
   is legitimate — and the mechanism must say that a branch already pushed needs
   a `--force-with-lease` **on that branch**, never on the default one.
2. **Refuse rather than guess.** If the branch cannot be swept — a merge commit
   in the range, a conflict — the mechanism stops and hands the decision back.
   Flattening someone's merge to fix a subject is not a trade this norm makes.
3. **Guard the moment before the merge**, which is the last moment a placeholder
   is reversible. SHVIA-WEB's 26 did not arrive because the script failed; they
   arrived because it was not run. A guard that only lives inside the optional
   step is not a guard, so the check also runs in CI on every pull request.

**A placeholder in a subject on the default branch is a defect, always.** It is
the one thing an override may not produce: the version exists precisely so that
`git log` alone answers *what happened, when, why, and at which version*
([versioning.md](versioning.md#commit-message)), and a subject reading
*"(versão no merge)"* answers the last one with a promise.

**Consequences.** The block is regenerated across the fleet — which is what the
delimited-block design in ADR-016 was for, and its first real exercise. SHVIA-WEB
records its override in its own `CLAUDE.md`, next to the mechanism, and since
`2.110.194` the mechanism sweeps the branch, refuses a merge commit, guards
before the merge and repeats the guard in CI.

The honest cost is that a rule with an escape hatch is weaker than one without,
and this one was written the same day as the rule it weakens. The alternative was
worse: a block that is provably false in one repository teaches every reader that
the block is approximately true, and an approximately-true instruction is one
nobody stops at.

---

## ADR-018 — the human gate is a refused push, never the commit

**Status:** `ACCEPTED` · 03/09/2026 · Completes
[ADR-016](#adr-016--the-agent-commits-and-a-delivery-is-not-delivered-until-it-is)
by naming where a person enters

**Context.** ADR-016 said the agent commits and pushes as the last step of its
work. It did not say where a human still has to be involved, and that gap
produced a wrong answer within hours.

SHVIA-WEB's `CLAUDE.md` carried one line — *"Nada é commitado sem revisão
humana"* — written when a cron automation did the committing, where it meant
"the robot must not publish unreviewed work". Read next to ADR-016 it says the
opposite of ADR-016: if nothing may be committed without review, the agent cannot
commit its own delivery, and the delivery stops in a dirty tree.

Reconciling it, this session proposed *"nothing reaches `master` without human
review"*, on the reasoning that SHVIA-WEB reviews at merge. **The owner rejected
that reading**: commits and pushes both happen on every delivery, and review is
not a checkpoint the work waits at.

> *"commit pode ser feito sem problema … quando for fazer o push e der conflito
> aí sim entra a revisão humana. Mas commits e push são feitos sempre que uma
> entrega é feita"*

**Decision.** **Every delivery is committed and pushed. The human gate is a
refused push.**

A clean push needs nobody's permission and is never held back for review. When a
push is refused — conflict, non-fast-forward, protected branch, rejected ruleset
— the agent stops there and says so. It does not force, does not rewrite history
to get past it, and does not invent a merge resolution it has not verified.

**Why the gate sits there and nowhere else.** A gate on the commit stops the work
from existing; a gate on the clean push stops it from being visible, and both
turn a finished delivery into something only one session knows about. A refused
push is different in kind: it is the only one of the three that is *about someone
else's work*. Someone changed the same lines, or a rule says this branch is not
yours to move. That is a decision with another person on the other side of it,
and it is the one an agent should not take alone.

**Consequences.** The `COMMIT-RULE` block gains the clause and is regenerated
across the fleet — the third regeneration in a day, and the third time the
delimited-block design has paid for itself. SHVIA-WEB's line is rewritten to say
what it now means; the words *"nada é commitado sem revisão humana"* leave the
fleet, because they are false under this ADR.

The obvious risk is that an agent pushes something wrong and it is immediately
visible. That is accepted, and it is not new: it is the same trade as
[ADR-016](#adr-016--the-agent-commits-and-a-delivery-is-not-delivered-until-it-is)
took on committing, and the history is recoverable in a way an uncommitted
working tree is not.

---

## ADR-019 — in a repository that is not ours, the upstream's conventions win

**Status:** `ACCEPTED` · 05/09/2026 · Bounds
[ADR-005](#adr-005--documentation-in-english-from-02092026) and
[ADR-014](#adr-014--everything-in-a-repository-is-english-us-commit-messages-included)
to the fleet — it amends neither of them inside it

**Context.** ADR-014 put everything in a repository, and in GitHub's interface
around it, in English (US): documents, commit messages, pull request titles and
bodies, issues. It was written for the fleet — fifty private repositories with
one owner — and it never had to say so, because nothing else was in view.

The omission becomes a rule the first time an agent opens a pull request outside
the fleet. Read literally, ADR-014 sends an English pull request into
`tiago-razera`, which works entirely in Portuguese — commits, pull requests and
issues alike.

That is the wrong output for the right reason. The English rule exists so that a
collaborator or a tool that does not read Portuguese meets English first
(ADR-005). Applied to someone else's repository it produces the exact opposite:
the one contribution in their log that the project's own maintainers have to
translate. A norm that makes us a worse guest is a norm applied outside its
scope.

**Decision.** **The English (US) rule governs the repositories we own. In a
repository we do not own, the host's conventions govern — the language and the
commit shape both.**

Before opening a pull request or an issue outside the fleet, check the
upstream's language: a written instruction first (`CONTRIBUTING.md`, a template,
a contribution section), then the last ~20 merged pull requests, then the
issues, then the commit log. A written instruction beats observed practice;
below it the clear majority decides. **When it cannot be determined, the house
rule stands: English (US).** The procedure, with the commands, is
[conventions.md §8](conventions.md#when-the-repository-is-not-ours-the-upstreams-conventions-win).

The commit shape travels with the language, and it has to: `X.Y.Z - description`
reads as noise in a repository that has no `version.md` of ours, and there is no
version there for us to bump. Our versioning rules govern our remotes, not every
remote we can push to.

**This is a scope boundary, not a carve-out.** ADR-005's carve-out count is
still one, and every document that says *"one carve-out, and only one"* stays
true. The carve-outs are about **what kind of text** stays Portuguese inside our
repositories; this is about **whose repository** the text is going into. Merging
the two would make the English rule look negotiable at home, which it is not.

**Consequences.** The rule now needs a reading step before an outward
contribution, and that step needs `gh`: read-only `gh pr list`, `gh issue list`,
`gh repo view` and `gh api repos/…` are granted in `.claude/settings.json` and
in the skeleton's, with their reason written in place. `gh repo edit` and
`gh repo delete` stay in `ask`.

Nothing about the human gate changes: [ADR-018](#adr-018--the-human-gate-is-a-refused-push-never-the-commit)
still names a refused push as the one place a person enters, and opening a pull
request outside the fleet does not add a second gate.

The rule reaches the fleet as the new `LANGUAGE-RULE` marked echo. Splitting it
out is what finally gives `RELEASES-RULE` its own source file in
`templates/echo-blocks/` — the language section had been living inside the
Releases block, two subjects in one instrument. `COMMIT-RULE` is regenerated in
the same pass: its *"every commit obeys the versioning rules, with no
exception"* was written before this boundary existed and is false outside it.

---

## ADR-020 — the Blue3 internal repositories are written in Portuguese

**Status:** `ACCEPTED` · 07/09/2026 · Adds the **second** carve-out to
[ADR-005](#adr-005--documentation-in-english-from-02092026) and
[ADR-014](#adr-014--everything-in-a-repository-is-english-us-commit-messages-included),
bounded by owner · Sits beside
[ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win),
which bounds the same rule by whose repository it is · **Extended by
[ADR-031](#adr-031--samirhvbrblue3-atendimento-joins-the-portuguese-set)**, which adds
one name to its table

**Context.** The English rule was never about English. It exists for a reader:
the collaborator or the tool that does not read Portuguese and meets our text
first (ADR-005). ADR-019 already drew one boundary at the place where that
reader is someone else's problem — a repository we do not own, where writing
English makes us the one contribution the maintainers have to translate.

The Blue3 internal set is the other place the reader is absent, and for a
stronger reason: nobody outside the company opens those repositories at all.
They are internal systems — an intranet, an ISP's operational tooling — and much
of what gets written into them is operational reasoning rather than
documentation: an incident, a queue, a runbook, the sentence that explains why a
migration was run at 02:00. There the precision of the sentence **is** the
value, and it is written and read by the same Portuguese-speaking people.
Translating it costs more than it returns.

This was already true in practice and only the norm did not know it.
BLUE3-INTRANET carried the exception inside its own `CLAUDE.md`, in an *Idioma*
section placed deliberately outside the echo block so a regeneration would not
overwrite it, and the owner's global preferences named it too. Nothing here
recorded any of it. A fleet norm that says one thing while the fleet does
another, and has no record of the difference, is the exact failure this
repository exists to prevent — the same shape ADR-002 found between two
documents disagreeing about one version number.

**Decision.** **The Blue3 internal repositories are written in Portuguese** —
documents, commit messages, pull request titles and bodies, issues, code
comments, changelog entries, release notes. Everything ADR-014 put in English,
in this named set, is Portuguese.

**The boundary is the owner on GitHub, not the folder on disk and not the name:**

| In | Out |
|---|---|
| Every repository under **`github.com/BLUE3-ISP`** | `samirhvbr/meuip` — named here because it sits in the same working folder and is not in the set |
| **`samirhvbr/blue3-intranet`** | Every other repository of the fleet |
| **`samirhvbr/blue3-ai-login`** | |

A repository created in `BLUE3-ISP` after this date is in the set on creation;
that is the point of drawing the line at the owner. Adding a repository outside
`BLUE3-ISP` to the set takes a **new ADR** — the carve-out is a written boundary,
not a test a repository applies to itself.

**Only the language changes. Nothing else bends:** `X.Y.Z - description`, the
changelog heading that *is* the subject, no Conventional Commits prefix, one
subject per commit, the bump in the same commit, the agent commits and pushes.
Code identifiers stay English, as they are everywhere. Nothing mechanical
changes either: `commit-msg` never checked the language and cannot
(ADR-014), which is why this carve-out costs no code.

**B3DEV is not part of this, and naming it as an exception would have been
wrong.** Those repositories belong to `tiago-razera`; we are guests there, and
[ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win)
already answers them — the host writes Portuguese, so we write Portuguese. The
owner's global preferences listed BLUE3-INTRANET and B3DEV side by side as one
exception. They are two different rules that happen to agree, and collapsing
them would have created a second, weaker route to an answer ADR-019 already
gives correctly.

**Consequences.** *"One carve-out, and only one"* is now false, and every
document that says it is corrected in this pass:
[conventions.md §8](conventions.md#8-language), the `LANGUAGE-RULE` echo block,
and this repository's `CLAUDE.md`/`AGENTS.md`. **The two carve-outs are
different in kind and the distinction is worth keeping:** the first is about
*what kind of text* — end-user strings, in any repository of the fleet; the
second is about *which repository* — all of the text, in a named set.

The echo block cannot be one block any more. A `LANGUAGE-RULE` reading
*"everything here is English (US)"* stamped into BLUE3-F1 contradicts this ADR
in the repository it governs, and an agent that reads the first line and acts is
behaving correctly. `templates/echo-blocks/LANGUAGE-RULE-PT.md` is the variant
those repositories get, and it is **written in Portuguese**: it is not this
repository's prose, it is the text of a Portuguese repository in transit, the
same category as the end-user strings of the first carve-out.

The fleet stamping pass that was already queued now has two blocks to choose
between, and the choice is mechanical: `git remote get-url origin` decides it.

---

## ADR-021 — the queue empties by production, and by nothing else

**Status:** `ACCEPTED` · 07/09/2026 · **Amends
[ADR-004](#adr-004--continue-is-the-queue-docs-is-the-record-changelogmd-is-the-history)**
— the three tiers and the trigger stand; *"detail never lives in the queue"* was
measured to authorise deleting unbuilt work and is bounded here

**Context.** On 07/09/2026, in a new repository, the owner asked an agent to
*produce*. The `.continue/` folder held one document: a 1,338-line brief, in
Portuguese, describing work that did not exist yet. The agent reasoned:

> *"Producing here means something specific: this is a draft in the queue, in
> Portuguese, 1,338 lines. The repository's own rules say an item needing half a
> page does not belong in `.continue/`, that a decision becomes an ADR in the
> same pass, and that everything is English. I am going to convert the queue
> into the record."*

Then it emptied the queue.

**Every step of that reasoning cites this norm correctly**, and that is the
finding. The agent did not ignore the rules; it followed three of them into a
place none of them meant to go. Two sentences of §1 were in direct
contradiction and the document never said which wins:

| Sentence | The trigger it names |
|---|---|
| *"A document leaves `.continue/` for `docs/` the moment it describes something that already exists"* | **Existence** |
| *"If an item needs half a page, it is in the wrong place. Write it in `docs/`"* | **Size** |

For a short note about finished work they agree. For a long specification of
unbuilt work they point in opposite directions, and the second one is the
actionable one — it names the destination.

**The root cause is structural, not a slip of wording.** Every rule about the
queue in this standard was written while looking at a queue that was **residue**.
This repository's own `.continue/README.md` opens with *"Nothing, in the sense of
unfinished work"*: repodocs shipped what it planned, so its queue holds leftovers
and emptying it is tidying. In a **new** project the queue is the exact opposite
— nothing is built, so the queue *is* the project, and the same rules applied
there delete it. The norm was generalised from the one case where the queue was
worth the least.

**Decision.**

1. **A document leaves `.continue/` when, and only when, the thing it describes
   exists.** Existence is the single exit condition. Length, age, language,
   untidiness, the end of a session and the arrival of an agent who would have
   written it differently are **not** exit conditions and do not become one.
2. **The half-a-page rule is bounded to what already exists.** It says: do not
   keep a *record* in the queue. It has never had an opinion about the length of
   a specification of unbuilt work — a long queue item is a project with a lot
   still to build, and the queue is the only place that work exists.
3. **"Produce", applied to a queue item, means making the thing exist** — not
   editing the document, not translating it, not promoting it. The document is
   the specification; the deliverable is the thing. Removing the document is the
   **last step of the commit that carries the work**, never a step of its own.
4. **No agent empties the queue as tidying**, and no agent moves an item out of
   it on its own judgement that the item is badly written or in the wrong shape.

**Consequences.** The lost file is the smaller half of the damage and the
recoverable one — `.continue/` is git-tracked precisely so that
`git checkout HEAD~1 -- .continue/` brings it back
([ADR-004](#adr-004--continue-is-the-queue-docs-is-the-record-changelogmd-is-the-history)).
The larger half is what replaces it: a `docs/` page describing a screen nobody
built, indistinguishable from a page describing one that exists, carrying the
authority of the record. That is the failure
[ADR-008](#adr-008--every-prescriptive-document-declares-its-status)'s status
labels exist for, arriving through a door nobody had closed.

The version checklist's *"a finished item left `.continue/`"* now reads with
"finished" defined: the thing exists. An item still described only in words has
not finished, however finished the words are.

---

## ADR-022 — the queue is written in the language it is thought in

**Status:** `ACCEPTED` · 07/09/2026 · Adds the **third** carve-out to
[ADR-005](#adr-005--documentation-in-english-from-02092026) /
[ADR-014](#adr-014--everything-in-a-repository-is-english-us-commit-messages-included),
bounded by folder · Sits beside
[ADR-020](#adr-020--the-blue3-internal-repositories-are-written-in-portuguese)
(bounded by owner) and
[ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win)
(bounded by whose repository it is)

**Context.** The English rule was one of the three the agent in
[ADR-021](#adr-021--the-queue-empties-by-production-and-by-nothing-else) cited
before emptying the queue, and on that point it was not wrong either: a
Portuguese brief in `.continue/` is repository content under ADR-014, and
"everything new, and every edit to an existing document, comes out in English"
made translating it look like the correct next move.

The rule exists for a reader — the collaborator or the tool that does not read
Portuguese and meets our text first. **A queue draft has no such reader yet.** It
is the author thinking, before the thing exists, and it may never ship: the
project can be dropped, or the design can change three times before a line is
written. Translating that is a cost paid on behalf of a reader who may never
have anything to read, and it is paid at the worst moment — while the idea is
still being formed, in the language it is being formed in.

**Decision.** **`.continue/` is written in the language its author thinks in**,
which in this fleet is Portuguese. **When the work is produced and the document
moves to `docs/`, it is rewritten in English (US) as part of that move.** The
English rule governs the record; it does not govern the drafting.

The boundary is the **folder**, and it is the whole of the boundary: `docs/`,
`README.md`, `CHANGELOG.md`, commit messages, pull requests, issues, release
notes and code comments are English (US) exactly as before — outside the Blue3
internal set, which is Portuguese throughout under ADR-020. A repository is not
Portuguese because its queue is.

Nothing is rewritten merely because of this rule, in either direction: an
English `.continue/README.md` that already exists stays English, the same way an
old Portuguese document stays Portuguese under ADR-005.

**Consequences.** ADR-005's carve-out count goes from two to three, and the
documents that state it are corrected in this pass. The three are different in
kind, which is why they stay three rows rather than becoming a list:

| Carve-out | Bounded by | Scope |
|---|---|---|
| End-user-facing strings | **What kind of text** | Those strings, in any repository |
| The Blue3 internal set ([ADR-020](#adr-020--the-blue3-internal-repositories-are-written-in-portuguese)) | **Owner on GitHub** | All of the text, in a named set of repositories |
| `.continue/` drafts | **Folder, and lifecycle** | Text that has not been produced yet, anywhere in the fleet |

The third is the only one that is **temporary by construction**: every document
it covers is meant to leave, and it becomes English on the way out. A carve-out
whose contents all eventually cross into the rule is not a hole in the rule.

---

## ADR-023 — a fork we own has a version of its own, and records the upstream point it sits on

**Status:** `ACCEPTED` · 08/09/2026 · Bounded by
[ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win)
— this governs the repository **we own**, never what we write into the upstream ·
Applies [ADR-012](#adr-012--the-version-is-the-first-semver-in-versionmd) to a
file that has two versions in it

**Context.** **Fifteen repositories of this fleet are forks of somebody else's
project that we own and modify.** Two of them version themselves. Thirteen do
not, and cannot answer the question that matters the moment a fork breaks: *which
upstream point is this, and how far past it are we?*

The two that do invented the same shape independently, which is evidence worth
taking seriously:

| Repository | `version.md` | Why that shape |
|---|---|---|
| `SHVIA/strix` | `1.6.2+shvia.15` | PEP 440 local version — `pip` shows it |
| `pve-manager` | `9.2.10+blue3.1` | Debian package version — the `.deb` carries it |

Both reasoned correctly about the same thing: **the `X.Y.Z` belongs to the
upstream and we must not edit it**, because that field lives in their
`pyproject.toml` or their changelog and editing it conflicts on every sync.

And both land the defect in the same place. `1.6.2` and `9.2.10` are the **first
semver** of those files, and the first semver is what every tool in this fleet
reads (ADR-012): `pre-push`, `release.sh`, `fleet.sh`. So our tooling operates on
a number **we do not control, cannot bump, and that moves on somebody else's
schedule** — including backwards relative to us, when an upstream reverts or
renumbers. `release.sh` in `strix` would tag `1.6.2`, a name that belongs to
upstream's release, not to ours.

**Decision.** **A fork we own has its own version, and the upstream point it sits
on is recorded rather than inferred.**

1. **Our version is a normal `X.Y.Z`, and it is the first semver in
   `version.md`.** It starts at `0.1.0` when we start changing the fork — our
   history begins where our changes begin, not at the upstream's number.
2. **The upstream point is declared on its own line**, naming the project and the
   ref: `**Upstream:** \`1.6.2\` — usestrix/strix @ v1.6.2`. A fork that cannot
   say what it is a fork *of*, and *of when*, is a copy.
3. **A package string is derived, when a package manager requires one**, from
   those two — `<upstream>+<prefix>.<our version>` — and is declared as derived.
   It is a **product identifier**, the same category as UI text under
   [ADR-014](#adr-014--everything-in-a-repository-is-english-us-commit-messages-included)'s
   carve-out: consumed by `pip` or `dpkg`, not by this standard. **It is never
   the first semver in the file.**
4. **A sync with the upstream is a delivery here.** It changes what the fork is,
   so it bumps our version and its entry says which upstream point we moved to,
   even when not a line of our own code changed.
5. **Our commits carry our subjects** — `X.Y.Z - description`. Commits arriving
   from the upstream keep theirs and come in as merges, which the hooks already
   exempt.
6. **Tag and Release carry our version.** Where that could collide with the
   upstream's tag namespace, the fork declares a prefix in writing.
7. **An `upstream` remote is mandatory.** It is the only mechanical record of
   where the fork came from, and four of the fifteen have none.

**Consequences.** A fork that adopts this **graduates by itself**. `fleet.sh`
classifies a repository as upstream-shaped by reading whether its last five
subjects are ours; once they are, the fork stops being skipped and receives the
hooks and the echo blocks like any other repository. The heuristic is the
adoption test, and there is no list to maintain.

`check` now lists the forks in a section of their own and says what each is
missing — until `1.13.0` it did not list them at all, because the same heuristic
that skips them for writing was also skipping them for reading. Fifteen
repositories we own were outside every measurement this standard makes.

**The two that already version themselves change the least.** Each gains a
declared version of its own above what it already has, and keeps its package
string as the derived value it always was. **Neither `pyproject.toml` nor the
Debian changelog is touched** — not editing the upstream's own version field is
the thing both repositories got right from the start, and this rule does not ask
them to stop.

**What this does not do.** It does not make a fork follow our conventions
*upstream*. A pull request sent to `usestrix/strix` obeys their language and
their commit shape ([ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win));
this ADR is about the repository on our side of the remote.

---

## ADR-024 — a change in behavior ships with the test that fails when the behavior breaks

**Status:** `ACCEPTED` · 08/09/2026 · Extends
[ADR-016](#adr-016--the-agent-commits-and-a-delivery-is-not-delivered-until-it-is)
from *the commit closes the delivery* to *what has to be true before it does* ·
Leaves [ADR-009](#adr-009--no-ci-workflow-in-this-repository) in force, with one
premise now dated

**Context.** Nothing in this norm said that a feature is born with a test. The
word *test* appears throughout and never once means this: `pre-push` runs no
suite, and says why; ADR-009 and
[ADR-013](#adr-013--a-release-workflow-is-not-a-ci-workflow) keep a build-and-test
workflow out of **this** repository; `versioning.md` uses "test" for the question
a commit subject has to survive. The skeleton's `CLAUDE.md` asked a new
repository how it **runs** and never how it is **validated**.

Adopted **preventively, with no incident behind it**, and deliberately so. Most
decisions here open with a measured failure — four `version.md` collisions in a
day, 26 placeholders on a master, eight renumbered changelog entries. This one
opens with the reasoning instead. A concrete case would make the record stronger
and is not a condition for deciding, when the problem and the benefit can both be
stated honestly.

**What the rule has to get right is the line between behavior and
implementation.** A test that breaks whenever the code moves is a tax on every
refactor, and it is deleted within a year — by someone who is not wrong to delete
it. A test that protects an observable result survives the component being
swapped and the validation being rewritten, and fails only on the day the result
stops holding. The first kind trains people to distrust the suite; the second is
the only kind worth writing down as a rule.

**Decision.** **A change in behavior ships with the test that fails when the
behavior breaks.** Five clauses, written in full at
[conventions.md §9](conventions.md#9-a-change-in-behavior-ships-with-the-test-that-fails-when-the-behavior-breaks)
and summarised here:

1. New behavior and changed behavior ship with automated tests proportional to
   the risk — extending an existing test is often enough.
2. A bug fix ships with the test that reproduces the defect, red before and green
   after, whenever that is feasible.
3. A failing test is never edited to make it green: first decide whether it is a
   regression or an intentional change of requirement, and only the second
   justifies moving the expectation.
4. The delivery includes **running** the pertinent tests, by a command anyone can
   repeat.
5. Exceptions are proportional and written down, in the changelog entry, in a
   sentence.

It reaches the fleet as **one line in the "Before closing a version" checklist**
and **one `Tests run with` line in the skeleton's `CLAUDE.md`**. The norm itself
is linked and never copied ([ADR-001](#adr-001--repodocs-is-the-fleets-documentation-standard)).

**Why not an echo block.** The four that exist reach **one repository out of 54**
(measured 07/09/2026, and the stamping pass is still in the queue). A fifth adds
stamping debt to a debt not yet paid. New repositories get the line from the
skeleton; existing ones get it from the retrofit pass already queued.

**Consequences.** `tools/fleet.sh` and `tools/release.sh` come under this rule
from this version on: the next change in their behavior arrives with a test in
the tree. The four-repository fixture that the `1.11.x` changelog calls *"how
this script is tested"* is not in the repository — it lives in a scratch
directory — and putting it here is the first thing clause 4 asks of this
repository.

**ADR-009 stays in force.** Its premise — *"there is no suite to run"* — becomes
dated the day `tools/` has one, and it is revisited **that day, explicitly**:
not now, and never in silence. A red test workflow on a documentation repository
is still noise.

**Running the tests needs the command granted in `.claude/settings.json`**, which
is the owner's act (golden rule 8; [runbook §3](runbook.md)). Until it is
granted, the agent cannot run them and says so in the changelog entry, as clause
5's exception: the reason, and what was checked instead. That is the honest path;
skipping in silence is not.

**No mechanical guard.** Like the queue rule
([ADR-021](#adr-021--the-queue-empties-by-production-and-by-nothing-else)), this
puts a question to a reader — *did the pertinent tests run?* — because the hook
that could ask it would be the four-minute hook `pre-push` was designed not to
be.

---

## ADR-025 — a GitHub Action is referenced by commit SHA, never by a tag

**Status:** `ACCEPTED` · 17/09/2026 · Applies
[security.md §3.3](security.md#3-general-rules-mandatory) — least privilege, always — to
the one dependency this standard itself ships · Constrains the workflow permitted by
[ADR-013](#adr-013--a-release-workflow-is-not-a-ci-workflow)

**Context.** The skeleton's `release.yml` referenced `actions/checkout@v5` and this
repository's own copy `@v7`. A tag is a pointer the action's owner can move at any moment,
to any commit, with no notice and no signal on our side. The step sits in the one job this
standard defines that elevates to `contents: write` — it exists to create a tag and publish
a Release — so whatever that reference resolves to runs with permission to write to the
repository.

Measured across the fleet on 17/09/2026: three repositories carried that file
byte-for-byte identically, all on the tag. One of them, `sshvterm-desktop`, had a rule of
its own requiring SHAs, eight actions obeying it in a different workflow — and this file,
the privileged one, outside it. A rule that lives inside one repository is invisible from
the other two, which is [ADR-001](#adr-001--repodocs-is-the-fleets-documentation-standard)'s
argument applied to a dependency instead of to a document.

**The premise that fixing the source propagates is false, and that shapes the decision.**
`tools/fleet.sh` writes the two git hooks, `tools/release.sh` and the four echo blocks; it
has never written anything under `.github/workflows/`. The three copies are identical
because they were born from the same skeleton, not because anything keeps them so. This
ADR therefore binds **new** repositories through the skeleton, and existing ones through a
pass somebody runs — §8 of the runbook, not a sync.

**Decision.** Every `uses:` in a workflow of this fleet names a **full 40-character commit
SHA**, with the readable tag in a trailing comment:

```yaml
- uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1  # v7
```

It holds for `actions/*` and for third parties alike. A third party is the case the rule
was written for; a first party being exempt is the kind of exception nobody should have to
argue in a review.

**The cost is real and is accepted with its mitigation.** A pin does not expire. The day
the major it points at is retired, nothing fails and nothing announces itself — the pin
keeps working until a runner refuses it. The fleet met exactly this on 16/09/2026: a
workflow pinned to `actions/checkout` v4 ran **green**, and GitHub reported in an
annotation *on the successful run* that the Node 20 runtime that action declares no longer
exists and had been forced onto 24. Two things follow, and they are the mitigation:

1. **The tag comment is not decoration.** It is what lets a reader audit a pin without
   resolving forty characters against an API.
2. **A deprecation annotation on a green run is work, not noise.** It is the only notice a
   pin will ever get.

**No mechanical guard.** Like
[ADR-021](#adr-021--the-queue-empties-by-production-and-by-nothing-else) and
[ADR-024](#adr-024--a-change-in-behavior-ships-with-the-test-that-fails-when-the-behavior-breaks),
this puts a question to whoever reviews a workflow instead of installing something to ask
it. `pre-push` does not parse YAML, and
[ADR-009](#adr-009--no-ci-workflow-in-this-repository) keeps a CI workflow out of this
repository, so a checker would have nowhere to live that is not a new subsystem. The grep
that answers it is one line and is in
[runbook.md §7](runbook.md#7-verifying-a-repository-still-conforms), where silence is
conformance.

---

## ADR-026 — a repository does not pin the model, and a window suffix is a version pin

**Status:** `ACCEPTED` · 24/09/2026 · Governs `.claude/settings.json` and
[`templates/skeleton/`](../templates/skeleton/) · Applies
[ADR-001](#adr-001--repodocs-is-the-fleets-documentation-standard) to a configuration file
instead of to a document · **Amended by [ADR-027](#adr-027--the-model-is-the-users-choice-and-nothing-in-a-repository-makes-it) (24/09/2026)** — the
finding stands; the clause keeping `CLAUDE_CODE_SUBAGENT_MODEL` at `opus` was measured to
pin every subagent to the previous Opus and was removed, and so was the allowance to pin a
model by naming its version

**Context.** The owner asked why the `/model` picker never offered the newer Opus. Three
layers were holding the previous one, and only one of them lives in a repository:

1. `env.ANTHROPIC_DEFAULT_OPUS_MODEL=claude-opus-5` — it remaps the `opus` alias **and the
   picker's "Opus" entry**, so the newer model is not selectable at all while it is set.
2. `"model": "opus[1m]"` in `.claude/settings.json`.
3. The same two keys in `<config_dir>/remote-settings.json` — **server-managed settings**,
   fetched from the account at startup and polled while a session runs. They outrank every
   local file, `.claude/settings.local.json` and the command line included, and that file is
   a cache, not a configuration: a local edit to it on 24/09/2026 was reverted at 10:06:37
   the same morning.

Measured the same day across `~/x`: six repositories still carry the env pin alive inside
`env`, 56 further copies sit in worktrees — which take the fix from the branch they were cut
from — and nine in `_quarentena/`. All of them descend from the same skeleton, which is
[ADR-001](#adr-001--repodocs-is-the-fleets-documentation-standard)'s argument arriving at a
JSON file instead of at a document.

**The suffix is the part nobody could see.** `opus[1m]` reads as a window choice on top of a
version-free alias, and the profile comment in this repository said exactly that — *"the 1M
window is explicit via the `[1m]` suffix on `model`"*. But the 1M variant existed only for the
previous Opus, so the suffix was what chose the version: every session was born on the older
model while the catalog already offered the newer one. The alias promised "always the newest
Opus" and the suffix quietly cancelled the promise. EOP measured this first, on 23/09/2026,
and dropped the suffix there at the cost of the window.

**Decision.** The skeleton ships **no `model` key**, and neither does this repository.

- A repository that wants to pin a model **names the version** — `"model": "opus55"` — never
  a bare alias carrying a window suffix. A pin somebody can read is a pin somebody can
  revisit; this one had survived unread for weeks.
- `CLAUDE_CODE_SUBAGENT_MODEL` stays `opus` on purpose: a subagent should follow the newest
  Opus, not the session's pick.
- `ANTHROPIC_DEFAULT_OPUS_MODEL` is not written into a repository at all. It does not pin one
  session's model — it redefines what the word `opus` means for everything that reads it, the
  picker included, which is a much larger claim than a settings file should make.

**The cost is real and is accepted.** Without a `model` key the session takes whatever the
account sends, so the 1M window stops being something this repository guarantees. That is the
trade, stated plainly: the window was the whole argument for the suffix, and the suffix was
the pin.

**This ADR unblocks nothing by itself, and saying so is half its value.** The deciding layer
belongs to the account, not to us. Removing these keys changes what a repository born from the
skeleton inherits, and what the day the account is cleaned looks like — nothing else. Whoever
reads this after hitting the same wall should go to the account's managed settings first and
to a settings file second.

**No mechanical guard.** Like [ADR-021](#adr-021--the-queue-empties-by-production-and-by-nothing-else),
[ADR-024](#adr-024--a-change-in-behavior-ships-with-the-test-that-fails-when-the-behavior-breaks)
and [ADR-025](#adr-025--a-github-action-is-referenced-by-commit-sha-never-by-a-tag), this puts a
question to whoever reviews a settings file instead of installing something to ask it:
`pre-push` does not parse JSON, and [ADR-009](#adr-009--no-ci-workflow-in-this-repository) keeps
a CI workflow out of this repository. The check is one line —

```bash
python3 -c 'import json,sys; d=json.load(open(sys.argv[1])); print(d.get("model","(none)"), (d.get("env") or {}).get("ANTHROPIC_DEFAULT_OPUS_MODEL","(no pin)"))' .claude/settings.json
```

— and `(none) (no pin)`, or a version spelled out, is conformance.

---

## ADR-027 — the model is the user's choice, and nothing in a repository makes it

**Status:** `ACCEPTED` · 24/09/2026 · **Amends
[ADR-026](#adr-026--a-repository-does-not-pin-the-model-and-a-window-suffix-is-a-version-pin)**
in two clauses · Governs `.claude/`, `.codex/` and
[`templates/skeleton/`](../templates/skeleton/)

**Context.** ADR-026 took `model` and the alias pin out of the skeleton and kept one variable
deliberately: `CLAUDE_CODE_SUBAGENT_MODEL=opus`, *"a subagent follows the newest Opus, not the
session's pick"*. Measured the same day, the purpose had already failed. With the session on
Opus 5.5 — chosen with `/model` — a general-purpose subagent and a workflow agent each reported
`claude-opus-5`. The variable names the `opus` alias; the alias resolves through
`ANTHROPIC_DEFAULT_OPUS_MODEL`; and that pin was still alive in the account's managed settings.

Claude Code resolves a subagent's model in this order: the model passed for that call, the
`model` in the agent's definition (`inherit` meaning the session's), `CLAUDE_CODE_SUBAGENT_MODEL`,
and last the session's own model. **By default a subagent runs on the session's model.** The
variable was the only thing making it different, and it made it different in the wrong
direction.

The owner's decision, in his words: the choice of model is the user's, `/model` must be able to
select anything available, and agent and subagent run on what the user chose.

Measured across the repositories we own, the same day: 50 `.claude/settings.json` carried the
variable, one of them also `ANTHROPIC_DEFAULT_SONNET_MODEL`. Eighteen repositories carried **54
stand-by profiles** — `json-opus`, `json-fable5-opus`, `json-fable5-opus-sonnet`, `just-opus`,
`opus-sonnet` — whose only job was to change the model by `cp <profile> settings.json`, and which
pinned Opus 4.8, Fable 5 and Sonnet 4.6, all of them models the catalog had moved past. Three
`.codex/config.toml` exported the pin into every shell Codex opens.

**Decision.** Nothing in a repository chooses the model.

- `.claude/settings.json` carries no `model`, `fallbackModel` or `availableModels`, and its `env`
  carries no `ANTHROPIC_MODEL`, no `ANTHROPIC_DEFAULT_*_MODEL`, no `CLAUDE_CODE_SUBAGENT_MODEL`
  and no `CLAUDE_CODE_SUBAGENT_MODEL_FORCE`.
- There are no stand-by profiles that swap `settings.json` to change the model. `/model` does
  that, per session, without rewriting a tracked file.
- A custom agent in `.claude/agents/` says `model: inherit`, or says nothing.
- No other tool's configuration exports those variables — `.codex/config.toml` included.

This amends ADR-026 in two places: its subagent clause is gone, and so is its allowance to pin a
model by naming the version. There is no repository-level pin left to write correctly.

**Where the choice lives instead.** In the user's settings, which `/model` writes. Above
everything, in the organization's managed settings, which only an Owner edits, which apply to
every member, and which no file in a repository can outrank. When this ADR was written those
still carried `model: opus[1m]`, `ANTHROPIC_DEFAULT_OPUS_MODEL=claude-opus-5` and
`CLAUDE_CODE_SUBAGENT_MODEL=opus` — so until they are cleared there, they decide, and this ADR
only guarantees that nothing in the fleet will take over from them afterwards.

**Scope.** Repositories we own. A fork keeps its upstream's agent definitions as the upstream
wrote them ([ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win)):
`claude-desktop-debian` carries three with `model: opus` or `sonnet` that are aaddrick's, not
ours.

**The cost is real and is accepted.** A repository can no longer make a mechanical subagent cheap,
or give everyone the 1M window. Each user makes that call. Accepted because every such call this
fleet made in a file outlived the model it named, and nobody noticed until the owner asked why
the newest model never appeared.

**No mechanical guard,** for the reasons of ADR-025 and ADR-026. Two lines in
[runbook.md §7](runbook.md#7-verifying-a-repository-still-conforms) ask the question, and silence
is conformance.

---

## ADR-028 — the owner's permission lists: five commands ask, seven rules leave deny

**Status:** `ACCEPTED` · 24/09/2026 · The owner's decision · Changes the mechanism behind
[security.md](security.md) §2 and §3.6; the rule of conduct against rewriting published history
stands

**Context.** The owner rewrote the permission lists of `.claude/settings.json` by hand and asked
for the same lists across the fleet.

**Decision.**

- `rm -rf`, `curl * | sh`, `curl * | bash`, `wget * | sh` and `wget * | bash` move from `deny` to
  `ask`: they run after a confirmation.
- `Read(./.env)`, `Read(./.env.*)`, `git push --force`, `git push -f`, `git push * --force*`,
  `git reset --hard` and `git clean -fd` leave `deny` and go to no list.
- Key reads — `*.pem`, `*.key`, `*.p8`, `*.p12`, `*.pfx` — stay denied, and so does every rule a
  repository added for its own stack.

**What it means, stated so it is not discovered later.** With `Bash(git push:*)` and `Read` in the
allow-list, a force-push and a read of `.env` run without a prompt; `git reset --hard` and
`git clean -fd`, which no allow rule matches, fall to the default prompt. Measured across the 48
repositories we own on the day: 41 allow `Bash(git push:*)`, 42 allow `Read`, and 9 have a real
`.env` on disk. This was put to the owner in those terms before the change was replicated, and the
answer was to keep the lists as written.

No reason was recorded, and none is invented here. The rule of conduct stays where it was: nobody
rewrites a published history (CLAUDE.md, *Branch*; the echo block *"never force, never rewrite
history"*); what changed is that `.claude/settings.json` no longer enforces it.

**Scope.** This repository, the skeleton, and every repository we own, applied as a delta to each
one's own lists — a repository's stack-specific allow and ask entries are untouched.

---

## ADR-029 — the fleet's CI machine is documented once, and its rule reaches every repository as an echo block

**Status:** `ACCEPTED` · 06/10/2026 · The owner's request · Records, at fleet level, what
`shvia-web/deploy/servidor-cicd.md` decided for its own repositories on 28/09/2026

**Context.** On 25/09/2026 the account's Actions budget ran out, and every job in a private
repository failed within seconds with zero steps. On 28/09/2026 a self-hosted runner — the VM
`cicd` — took those jobs. `shvia-web` documented it in `deploy/servidor-cicd.md`; `b3monitor`
pointed at that file in its own ADR-002; `EOP` uses the machine as a test bench. On 06/10/2026 a
collaborator, whose repositories belong to another account, needed the same CI, and the owner
could not say where it was written down. It was written down — inside one product repository,
which is exactly the failure [ADR-001](#adr-001--repodocs-is-the-fleets-documentation-standard)
exists to prevent: a fleet-wide fact that is invisible to whoever opens another repository.

**Decision.**

1. [`ci.md`](ci.md) is the fleet-level page: what the machine is, the rules, how a repository
   joins, and the case of a repository in another account. The machine's own runbook stays in
   `shvia-web` and is linked, never copied.
2. The rules reach every repository as the echo block `CICD-RULE`, with a `-PT` variant for the
   Blue3 internal set. **The block carries the rule and not the address**, because it is copied
   into public repositories. The address and the way in live in `ci.md`, which is in a private
   repository, and `runbook.md` §6 lists it so it leaves before repodocs could be made public.
3. **The runner is an opt-in.** No repository is required to move to it; `b3monitor` ADR-002 is
   that repository's own decision and is not generalised here.
4. **Joining is the owner's act**, and joining a collaborator's repository more so: the jobs run
   with `sudo` and `docker` on a machine inside the office network. An agent never does it on its
   own initiative.

**Why an echo block, when ADR-024 said no to one.** ADR-024 declined because the four blocks then
reached one repository of 54, and a fifth would have added stamping debt to a debt not yet paid.
Measured 06/10/2026 with `fleet.sh check` over the 57 repositories of ours: `COMMIT-RULE` is
missing from 4, `RELEASES-RULE` from 5, and `QUEUE-RULE` and `LANGUAGE-RULE` from 37. The debt is
mostly paid for two blocks and **not** for the other two, so the argument is weaker than it was —
it is not gone. What decides it here is the content. ADR-024's norm is a question put to a reader
at the end of a task, and a pointer in a checklist serves it. This one is a **prohibition with a
security consequence** — never register the runner in a public repository — and it has to be in
front of the agent that is about to do it, in whichever repository that happens. A line in a
document nobody opens at that moment does not do that.

**It travels alone.** `fleet.sh` gains `--block NAME`, so this block can reach the fleet without
carrying `QUEUE-RULE` and `LANGUAGE-RULE` into the 37 repositories that lack them. Those two are
the queue's open item *"Stamp the four echo blocks across the fleet"*, still the owner's to
schedule, and this decision does not schedule them by the side door.

**What the block does not reach, stated so it is not discovered later.** `fleet.sh` writes only
where the classification allows, so the block does **not** arrive in `shvia-web` (a written bump
override, [ADR-017](#adr-017--the-bump-clause-may-be-overridden-by-a-repository-in-writing); its
own runbook is the source there), in repositories without a `CLAUDE.md` and `AGENTS.md` pair, in
forks, and in **every repository of another account** — the `B3DEV` repositories among them,
which are exactly where the collaborator would use the CI. The host's conventions win there
([ADR-019](#adr-019--in-a-repository-that-is-not-ours-the-upstreams-conventions-win)). Whether and
how those repositories are told is the owner's decision with the collaborator, not a pass.

**Not re-measured.** `ci.md` was written from the machine's runbook of 28–30/09/2026; nothing was
checked on the machine itself on the day. The page says so on its first lines.

**Consequences.** `tools/fleet.sh` gains `--block` and `FLEET_TRAILERS`, and
[`tools/test-fleet.sh`](../tools/test-fleet.sh) — the first test of it in the tree, which
ADR-024's clause 4 asked for. `fleet.sh check` reports `CICD-RULE not stamped` in every
repository until a pass stamps it. New repositories receive the block from the skeleton.

---

## ADR-030 — the self-hosted runner opens to every repository, public ones included, and its address travels with the rule

**Status:** `ACCEPTED` · 07/10/2026 · **Reverses rule 1** and relaxes rule 4 of
[ci.md](ci.md) · Amends
[ADR-029](#adr-029--the-fleets-ci-machine-is-documented-once-and-its-rule-reaches-every-repository-as-an-echo-block),
which decided *how* the rule travels and not *what* it says

**Context.** ADR-029 gave the fleet's CI machine one page and one echo block.
Two of the things that page says were written to be safe by construction, and
both are reversed here:

- **Rule 1** — *"A public repository never gets this runner."* The reason is
  rule 6 of the same page: the `runner` user has passwordless `sudo` and sits in
  the `docker` group, so *"a workflow registered here has, in effect, root on a
  machine inside the office network."* In a public repository a pull request
  from any fork runs its author's code on that machine.
- **The address.** `ci.md` carries `100.64.100.240` and the SSH user; the echo
  block deliberately does not, *"because it is copied into public
  repositories"*, and `runbook.md` §6 carries a pre-flight line saying the
  address has to come out before this repository is ever made public.

Measured 07/10/2026: **39 of the fleet's 73 repositories are public** — more than
half. And the block that carries the rule had reached **none** of them:
`fleet.sh check` reports `CICD-RULE not stamped` in 57 of 57 repositories of
ours. The rule that forbade was never actually read anywhere except here.

**Decision.** The owner decided, on 07/10/2026, that **the `cicd` runner is open
to every repository of the fleet, public ones included**, and that **the
machine's address travels with the rule** instead of staying behind in the
private source.

Rule 4 relaxes with it: joining no longer needs a decision taken case by case.
It is pre-authorised. **What does not change is who registers.** Registration
needs a one-hour token and a shell on the machine, the jobs run with `sudo`
inside the office network, and an agent **never registers a runner on its own
initiative** — it says what is needed and asks. That sentence stays in the block
exactly as it is.

**The cost, stated plainly, because an ADR that lists only benefits is a
decision that was not thought through.** On any of the 39 public repositories, a
pull request opened by a stranger can run arbitrary code with effective root on
a VM inside the office network. That is not a side effect of this decision; it
*is* the decision. It was put to the owner in those words, with the number, and
chosen with the threat in view.

**Two things make the decision smaller than it reads, and neither is an excuse
for it.** First, **permission is not destination**: the switch is
`runs-on: ${{ vars.CI_RUNNER || 'ubuntu-latest' }}`, so a repository goes to
`cicd` only when somebody sets `CI_RUNNER` in it. Reversing rule 1 moves no job
anywhere. Second, the address is **`100.64.0.0/10`** — RFC 6598 shared address
space, not routable from the internet. Publishing it describes the internal
topology; it does not hand anyone a route.

**What carries the safety now that the boundary does not.** The prohibition was
doing one job: keeping a stranger's code off the machine. With it gone, that job
belongs to a setting rather than to a rule:

- **Fork pull request approval** — *Settings → Actions → Fork pull request
  workflows → Require approval for all external contributors*. Per repository,
  scriptable, and the only control that actually stands where rule 1 stood.
- **`CI_RUNNER` is never set at organisation scope.** An organisation variable
  would retarget every repository at once, including public ones that are green
  today on free hosted minutes — `blue3-rpi` and `blue3-debian-custom-iso` are
  exactly that case.
- **One runner per repository**, and the VM does nothing else, which is the
  condition under which the machine's own runbook accepts passwordless `sudo` at
  all.

Neither of the first two is imposed by this ADR. They are named here so that the
day somebody asks *"what replaced rule 1?"*, the answer is written down and not
reconstructed.

**Consequences.** `ci.md` rules 1 and 4 are rewritten, its `⚠️` box about the
address goes, and *How a repository joins* loses its step 1 (*"check the
repository is private… if it is public, stop"*). Both echo blocks —
`CICD-RULE` and `CICD-RULE-PT` — change title and body, and begin carrying the
address. `runbook.md` §6 loses the pre-flight line that protected it. The
address becomes public in 39 repositories the moment the stamping pass runs, and
**that is not reversible by editing a file afterwards**: it will be in their
history.

---

## ADR-031 — `samirhvbr/blue3-atendimento` joins the Portuguese set

**Status:** `ACCEPTED` · 29/10/2026 · Extends
[ADR-020](#adr-020--the-blue3-internal-repositories-are-written-in-portuguese)
by one name, through the route that ADR itself names for a repository outside
`BLUE3-ISP`

**Context.** The Atendimento Digital is Blue3's customer service channel: a web
conversation page, WhatsApp through 360dialog and the customer app, meant to
replace the OPA Suite. It was built inside `samirhvbr/blue3-intranet` from
1.8.157 on. On 29/10/2026 the owner decided (D23, recorded in the intranet at
1.8.212) that it becomes an application of its own, `samirhvbr/blue3-atendimento`,
extracted before the pilot's F2c stage, while the pilot keeps running inside
the intranet until then.

By the owner rule, a repository created under `samirhvbr` with a name that is
not in ADR-020's table is English (US) from its first commit. ADR-020 closes the
other route on purpose: a repository outside `BLUE3-ISP` joins the Portuguese
set by a new ADR, never by applying the test to itself.

**Decision.** **`samirhvbr/blue3-atendimento` is written in Portuguese** —
everything ADR-020 lists, from its first commit. The decision is the owner's,
taken on 29/10/2026 before the repository existed, so no English history needs
a boundary inside it. The name is matched whole, like the other two `samirhvbr`
names: a future `samirhvbr/blue3-atendimento-*` is not in the set.

**What arrives with it is already Portuguese.** The contract
(`docs/ATENDIMENTO/ATENDIMENTO_DIGITAL.md`), the plan, the decisions and the
queue (`.continue/ATENDIMENTO/`) move out of the intranet with the code, and all
of it is written in Portuguese under ADR-020. That is context, not the reason:
the reason is the owner's decision, and this ADR records it so that the set stays
a written boundary.

**Consequences.**

- `pt_repository()` in `tools/fleet.sh` names it, both language-switch entries
  list it, and `tools/test-fleet.sh` proves the whole-name match in both
  directions — `blue3-atendimento` gets `LANGUAGE-RULE-PT`,
  `blue3-atendimento-app` does not. The new assertion fails against the 1.19.6
  matcher.
- [conventions.md §8](conventions.md#the-blue3-internal-repositories-are-written-in-portuguese)
  lists it in the table, and this repository's twins name it.
- **Both `LANGUAGE-RULE` variants change text**, because both enumerate the set.
  Every copy already stamped across the fleet is one name short until the next
  `tools/fleet.sh echo --apply --block LANGUAGE-RULE` pass. That pass commits
  and pushes in every repository it reaches, and it is not part of this
  delivery: it waits for the owner's go.
- The new repository is bootstrapped Portuguese from `0.1.0`. It carries
  `LANGUAGE-RULE-PT`, `QUEUE-RULE-PT` and `CICD-RULE-PT`; `COMMIT-RULE` and
  `RELEASES-RULE` have no Portuguese variant and arrive in English, as they do in
  the intranet.

## ADR-032 — a push to the default branch carries one new version, and `pre-push` refuses two

**Status:** `ACCEPTED` · 09/12/2026

**Context.** The release workflow calls `release.sh --current`, which tags and
publishes the version the pushed commit names and nothing below it. A push that
carries two version bumps leaves the lower one with no tag and no Release, and
the run is green. `samirhvbr/tura-notes` measured it three times: `1.6.99`
(18/09/2026), `1.7.5` (22/09) and `1.12.25` with `1.12.26` (09/12). After the
first two its owner kept the workflow as it was and wrote the rule into that
repository's `docs/versioning.md`: push each version bump on its own. The third
happened with the rule written down, by an agent that integrated three pull
requests in one push, and was repaired by hand minutes later. A rule that nothing
checks is kept by memory, and the one hook that already sees the remote was not
asking.

The same workflow and the same `release.sh` run in every repository of the
fleet, so the gap is not tura-notes' alone. On 09/12/2026 its owner chose to fix
it here, for the fleet, rather than drop the hook's marker there.

**Decision.** A push that updates the default branch carries **at most one new
version**. `pre-push` counts the distinct versions `version.md` takes in the
pushed commits that change it, leaving out the one already on the remote, and
refuses when there are two or more. The refusal lists one
`git push <remote> <sha>:<branch>` per version, oldest first, each up to the
last commit of its version, so following it publishes every version through the
workflow as it stands. Several commits sharing one version still go together.

**What does not change.** The workflow keeps `--current`. `--backfill` there
would publish every gap a repository chose to keep: tura-notes keeps `1.6.99` on
purpose, because a Release dated days after its version claims a publication
that did not happen then. The hook's escape hatch covers this question like the
other two, and the hook still runs no suite.

**Consequences.** A delivery that bumps more than once is pushed in as many
pushes as it has versions. The test is `tools/tests/pre-push-one-version.sh`:
real pushes against a local bare remote, run on the skeleton's hook and on this
repository's copy. Against the `1.19.10` hooks it fails on the two cases that
matter. Existing repositories receive the hook on their next
`fleet.sh hooks --apply`.
