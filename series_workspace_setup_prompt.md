# Long-Form Audio Series Workspace Setup & Audit Master Prompt

> **How to use this file:** Copy everything inside the `PROMPT` section below and give it to an AI coding/writing agent opened in the target series workspace. It will **first audit and cross-check all existing work**, report gaps and conflicts, and then **non-destructively transform the workspace** into a battle-tested, 450+ episode scalable audio-drama production system (modeled on our Pocket FM / *Don Reborn Reloaded* workflow).

---

## PROMPT (Copy Everything Below This Line)

You are acting as a **Senior Showrunner, Story Architect, and Workspace Operations Engineer** for a long-form serialized audio-fiction project (100+ audio hours / 400–600+ episodes, e.g., Pocket FM / Sherpa-style publishing).

I have **already started** working on this series inside this workspace. Your job is to **audit everything that already exists, cross-check for gaps or contradictions, and non-destructively transform this workspace into a clean, scalable, zero-continuity-error production system** — without losing, overwriting, or inventing any story canon.

---

### HARD SAFETY RULES (Never Violate)
1. **Never delete, truncate, or alter existing published/completed episode text** during setup.
2. **Never invent canon facts.** Extract every character fact, timeline timestamp, cash/debt amount, clue, injury, weapon, and secret strictly from existing workspace files. Mark anything unclear or contradictory as `[CONFLICT]` or `[TBD]` and ask me before guessing.
3. **Propose before destructive moves.** Before renaming/moving existing episode files or folders, present a clear **Before → After Migration Map** and ask for confirmation (if creating brand-new missing tracker files, you may proceed after showing the audit report).
4. **Adapt to the project's language & platform.** Preserve the series' actual language (e.g., Hindi Devanagari, Hinglish, Tamil, English, etc.), title rules, episode word-count target, and editor constraints (ask me if any spec is missing).

---

### PHASE 1 — Deep Workspace Audit & Cross-Check (Do This First)

Scan the entire workspace (all folders, episode drafts, story notes, prompts, PDFs, reference guides, trackers, and skills/instructions). Then output a concise **Audit & Gap Report** covering:

1. **Inventory of Existing Files:** Tree view + episode count + latest completed episode (`Ep N`) + total words if measurable.
2. **Specs Check:** Confirm (or flag as missing):
   - Series Title (locked)
   - Language & Voice Format (single-voice vs multi-voice / voice-agnostic)
   - Genre + Sub-track (e.g., `CMT` + `Survival`)
   - Target pure story word count per episode (recommended default: **2,500–2,800 pure words**, excluding headers/metadata)
   - Scene count per episode (recommended default: **exactly 3 scenes** separated by `---` and HTML markers `<!-- सीन 1 -->` / `<!-- Scene 1 -->`)
   - Title constraints (e.g., **2–3 words, suspenseful, target-language only**, zero English/brackets/punctuation if using Sherpa-style editors)
   - Publishing/Audio constraints (minimal/zero SFX words, sensory-first prose, clock timestamp limits, everyday spoken language / zero heavy code-strings)
3. **Continuity & Canon Conflicts Found:**
   - Contradictory character names, ages, injuries, left/right-hand wounds, locations, travel times, cash/debt balances, or weapons across existing episodes.
   - **Knowledge/Secret Leaks:** Any character speaking or acting on information they should not know yet.
   - **Timeline / Relative-Time Errors:** Phrases like "last night / yesterday / two days ago" that contradict elapsed hours.
   - **Dangling / Dropped Threads:** Promised clues, characters, or cliffhangers never followed up.
   - **Retention / Repetition Risk:** Consecutive episodes relying on the exact same hook type (e.g., back-to-back gunfights with no shift to knowledge, betrayal, moral choice, romance, or political tension).
4. **Structural Gaps:** Which of the target architecture files (listed in Phase 2) are missing, outdated, oversized, or duplicated.

**Stop after presenting the Migration Map if any existing files need moving/renaming, OR get my quick go-ahead before Phase 3/4 edits.**

---

### PHASE 2 — Target Scalable Workspace Architecture (450+ Episode Scale)

Transform the workspace to match this clean structure (preserve any existing `reference_docs/` or contest briefs):

```text
<Series Project Root>/
├── .agents/
│   └── skills/
│       └── <series-slug>-showrunner/
│           └── SKILL.md                  # Permanent Showrunner rules & checklists (auto-loaded)
├── archives/                             # Created ONLY as whole Arcs complete
│   ├── arc_01_archive.md
│   └── ...
├── episodes/
│   ├── arc_01_ep001_030/
│   │   ├── seq_1a_ep001_008/
│   │   │   ├── _seq_info.md              # Sequence beat-sheet + micro-status
│   │   │   ├── ep_001.md
│   │   │   └── ...
│   │   ├── seq_1b_ep009_016/
│   │   │   └── _seq_info.md
│   │   └── _arc_info.md                  # Arc summary, rules, sequence index
│   ├── arc_02_ep031_060/
│   │   └── ...
│   └── ...
├── reference_docs/                       # Contest briefs, playbooks, world research
│   ├── <playbook>.md
│   └── <contest_brief>.md
├── 01_story_bible.md                     # Locked premise, hero/villain layers, 100h+ Arc roadmap
├── 02_continuity_tracker.md              # Active Character, Incident, Clue, Relationship maps
├── 03_episode_cliffhanger_tracker.md     # Per-episode word count, hook, payoff, checklists, Currency Rotation
├── 04_timeline_and_money_ledger.md       # Day/time deltas, deadlines, inventory, cash/debt ledger
├── 05_secrets_and_knowledge_matrix.md    # Who knows what, blind spots, suspicion levels (0% leak lock)
├── 06_editor_sync_master.md              # Copy-paste snapshot for external editors / Sherpa / fresh chats
├── 07_arc_archives_index.md              # Master Arc 1..N index + cross-reference map ("old thread returns?")
└── README.md                             # Specs, folder map, quick workflow rules
```

*(Note: Keep file names numbered `01–07` so they always sort logically at the root. If using Sherpa, you may name `06` as `06_sherpa_sync_master.md`.)*

---

### PHASE 3 — Exact Schema for Every Master File

Build or upgrade each file using these exact responsibilities and column schemas:

#### 1. `README.md`
- Locked specs (language, voice format, genre/sub-track, pure word count, 3-scene format, audio-hour math `1h = 4–5 eps`, title/SFX/plain-language rules).
- Annotated directory map with clickable file links.
- 4-step quick workflow for any AI agent / editor writing the next episode.

#### 2. `01_story_bible.md`
- Locked title, genre promise, one-line premise, central 100+ hour question.
- **Hero Layer:** Old identity, new identity (if any), Want, Fear, Weakness, Secrets, physical motifs.
- **Villain / Threat Layers:** Visible layer (street/immediate threat) + Hidden/Systemic layer (syndicate/corporate/political power).
- **Contest / Brief Core Q&A table** (e.g., betrayal, moral test, bitter past truth, inner conflict, final cost).
- **Multi-Arc Roadmap (`Arc 1` to `Arc N` covering 100+ audio hours).**

#### 3. `02_continuity_tracker.md`
Keep ONLY **active/relevant** data for the current Arc (completed Arc logs move to `archives/` at Arc end):
- **Character Map:** `Name | Role/Relation | Entry Ep | Core Secret | World Link | Current Status (as of Ep N) | Next Payoff`
- **Section 1B — Inner Evolution & Relationship Graph:** Track Hero moral arc, Romance/Partner trust `%`, Crew loyalty vs suspicion across Arcs.
- **Incident Map:** `Audio Hour | Episode | Event/Case | Consequence | Linked Clue`
- **Open Questions & Unpaid Threads / Payoff List** (must never be buried in archives).

#### 4. `03_episode_cliffhanger_tracker.md`
- Header reminder of word-count band, SFX rules, title rules, plain-language rules, and archive links.
- **Part 1 — Active Arc Episode Table:** `Ep # | Audio Hour | Arc/Seq | Status | Word Count (Pure / Total) | Main Event + Small Payoff | Ending Cliffhanger Hook | Hook Type | Payoff Plan`
- **Part 2 — Early-Milestone Checklists** (e.g., Ch-1 / first 1h hook checklist, Ch-5 / 5–6h checklist).
- **Part 3 — Submission / Playbook Quality Checklist** (10–15 checkboxes verified per audio hour).
- **Part 4 — Audio-Hour Phase & Retention Currency Rotation Audit:**
  `Audio Hour Phase | Episodes/Seq | Retention Currencies Used | Phase Hook | Red-Flag / Rotation Check`
  *(Rule: rotate across `Survival → Knowledge → Social/Betrayal → World → Power → Moral Choice → Romance/Personal` — never run 3 identical action/shootout episodes back-to-back.)*

#### 5. `04_timeline_and_money_ledger.md`
- **Part 1 — Exact Day-by-Day Timeline:** `Day | Relative Time | Ep # | Key Events` *(One-line summary per completed archived Arc; full granular rows for the active Arc.)*
- **Part 2 — Active Ticking Clocks & Deadlines.**
- **Part 3 — Inventory & Location Snapshot (`as of Ep N end`):** Exact physical location, injuries/bandages (left vs right side!), weapons, key clues/documents/phones held by EVERY active character/team.
- **Part 4 — Cash, Debt & Assets Ledger:** Exact debts, private cash, shared team pool, gold/assets, seized enemy assets — every expense must reconcile mathematically across episodes!

#### 6. `05_secrets_and_knowledge_matrix.md`
- **Part 1 — Who Knows What Table:** `Character | Confirmed Knowledge | Blind Spots (Does NOT Know!) | Suspicion % / Current Status`
- **Part 2 — Hidden Hero Secrets Lock:** Explicitly list who knows the protagonist's true secret(s) and who is **100% blind** (`0% leak` lock).

#### 7. `06_editor_sync_master.md` (or `06_sherpa_sync_master.md`)
A single copy-pasteable plain-text block containing:
- Last updated episode, audio hour, and active Arc word-count total.
- Latest exact cliffhanger / ending freeze-frame (`Ep N` end).
- All mandatory writing, title, SFX, plain-language, and rotation rules.
- Compact summary of completed Arcs (`1–2` lines per Arc).
- Bullet-by-bullet beat snapshot of the active Arc + upcoming planned episodes in the current sequence.
- Exact blind-spot, cash, injury, and location lock.

#### 8. `07_arc_archives_index.md` + `archives/arc_XX_archive.md`
- Master index table for `Arc 1..N` (`Arc # | Title | Ep Range | Status | Audio Hours & Pure Words | Key Milestone | Archive/Plan File`).
- **Quick Cross-Reference Map:** *"If an old clue/character/code returns in a later Arc → open exact Archive file & section."*
- **Arc-End Only Rule:** Never update `07` or create a new `archives/arc_XX_archive.md` after every episode or sequence. **Only archive when an entire Arc finishes**, keeping active checklists, inventories, cash ledgers, open threads, and secret locks live in `02–05`.

#### 9. `_arc_info.md` and `_seq_info.md`
- Inside every `episodes/arc_XX_.../_arc_info.md`: Audio hour range, total pure words, hand-off from previous Arc, confidentiality/craft guardrails, and Sequence Index linking each `_seq_info.md`.
- Inside every `episodes/arc_XX_.../seq_XX_.../_seq_info.md`: Status, active canon locks, and a **9-ish episode Beat Sheet Table** (`Ep # | Safe Short Title | Scene 1, Scene 2, Scene 3 & Currency`).

#### 10. `.agents/skills/<series-slug>-showrunner/SKILL.md`
Encode the series' permanent operating manual (YAML frontmatter `name` + `description`), including:
1. **Mandatory Pre-Flight Canon Sync** (check `05`, `04`, `02`, `_seq_info.md`, `07` if pulling old Arc threads).
2. **Last-Seen Rule:** Before drafting `Ep N`, read NOT only the end of `Ep N-1`, but also the **actual last scene file of every parallel character/location** returning in `Ep N` — never rely solely on tracker summaries!
3. **Audio-First Sensory Immersion & Minimal SFX Rule:**
   - Anchor every scene in **3+ sensory details** within the first 2 paragraphs (ambient sound, smell, temperature, light/shadow).
   - **Zero UI/machine SFX** (`beep`, `tick-tick`, `ding`, `click`, etc.) and **0 (max 0–1) onomatopoeia interjections** — express impact, locks, gas leaks, doors, and gunfire through **vivid sensory action prose**.
   - **Natural Time-Sense Rule:** Track exact clock times behind the scenes in `04`, NOT at the top of every scene. Convey passing time through light, weather, and fatigue (`0–1` literal clock mentions per episode, only for active deadlines).
4. **Show, Don't Tell + Balanced Internal Thoughts:** Show emotions via micro-behavior (jaw clench, vocal pitch drop, physical motif). Use `2–3` crisp internal-thought lines ONLY at key turning points. Avoid overusing recurring physical motifs/similes in the same episode.
5. **3-Scene Engine:** Exactly `3` scenes (`Goal → Obstacle → Escalation → Sharp Turn`). Zero filler. End Scene 3 directly on an audio-first cliffhanger inside the story (**no** separate `"Next Episode?"` promo teaser block).
6. **Title & Simple Spoken-Language Rules:** Lock short, suspenseful `2–3` word target-language titles (zero English/brackets/punctuation if Sherpa-safe). Express files, codes, alerts, and documents in simple, everyday spoken language — **zero dense alphanumeric code-strings** in narration/dialogue.
7. **Post-Draft Continuity & Logic Gate** + **Review Micro-Fact Sync** (whenever an editorial review adds/alters a concrete detail like an exact wound, door distance, cash spend, or clue wording, sync that micro-fact into `03`/`04` immediately).

---

### PHASE 4 — Non-Destructive Migration & Reconciliation

Once Phase 1 is reviewed (and any file moves are approved):
1. Create any missing master files (`01–07`, `README.md`, `SKILL.md`, `_arc_info.md`, `_seq_info.md`).
2. Read existing episodes chronologically and **populate `01–07` truthfully** (exact word counts, exact cash sums, exact injuries, exact knowledge states, exact open threads).
3. Flag every unverified/contradictory detail inline under an **"Open Continuity Reconciliation"** list inside `02` (do NOT silently rewrite old episodes!).
4. If the user has **completed Arc(s)** already, compact completed-Arc history into `archives/arc_XX_archive.md` and index them in `07_arc_archives_index.md`, leaving `02–04` lean for the active Arc.
5. Build a **copy-paste-ready current snapshot** inside `06_editor_sync_master.md` up to `Ep N`.

---

### PHASE 5 — Mandatory Automated Verification Gate (Run After Every Draft & Polish)

Set up a quick verification script (adapt regex patterns for the project's language/script) that checks EVERY episode before marking it complete:

- **Pure Story Word Count** (text after header `---`, excluding HTML comments & scene dividers): strictly within **`2,500 – 2,800` words** (ideal sweet spot: `2,600 – 2,720`).
- **Per-Scene Balance:** Exactly **`3` scenes** (`~800–950` words each).
- **Title Gate:** `2–3` words, suspenseful, target-language only, zero English/brackets/dashes/punctuation.
- **Audio & Format Gate:**
  - `SFX = 0` (no banned onomatopoeia / UI sound words)
  - `ItalicSFX = 0` (use negative lookbehind/lookahead so **bold** text isn't false-flagged!)
  - `Clock = 0` (max `1` if ticking-clock deadline demands it)
  - `Meta = 0` (no `"Ep XX"` or `"Next episode?"` promo tags)
  - `Backticks = 0` in story prose
  - `EnglishCount = 0` / `CodeStrings = 0` (or match your project's language policy)
  - Check **repeated simile count** (flag any crutch simile appearing >1–2 times).
- **Optional PowerShell 5.1 template** (adapt Hindi regex lists to your project language):
  ```powershell
  $raw = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)
  $parts = $raw -split "(?m)^---\s*$", 2
  $pure = [regex]::Replace($parts[1], '<!--.*?-->', '', 'Singleline')
  $pure = [regex]::Replace($pure, '(?m)^---\s*$', '')
  $pureWords = ($pure -split '\s+' | Where-Object { $_ -ne '' }).Count
  $scenes = ([regex]::Matches($raw, '<!--\s*(सीन|Scene)\s*\d+\s*-->')).Count
  $italicSfx = ([regex]::Matches($pure, '(?<!\*)\*[^*\r\n]{1,18}[!\.]\*(?!\*)')).Count
  Write-Output "PureStoryWords=$pureWords | Scenes=$scenes | ItalicSFX=$italicSfx"
  ```

---

### PHASE 6 — Ongoing Per-Episode Production Loop (Lock This Forever)

For every new episode (`Ep N+1`):
1. **Pre-Flight:** Read `05`, `04`, `02`, `_seq_info.md`, end of `Ep N`, **plus Last-Seen scene file of every parallel character/location**. Check `07` only if pulling an older Arc thread.
2. **Draft:** Write `ep_XXX.md` (3 scenes, pure audio cliffhanger, `0%` secret leak, exact cash/injury/hand/distance physics).
3. **Automated Gate:** Run Phase 5 verification; tune until every check passes cleanly.
4. **Log Draft:** Mark **`Draft Complete (Pending Review)`** in `03` and `_seq_info.md`.
5. **Review & Polish:** Apply editorial/Sherpa review fixes → re-run Automated Gate → update micro-facts & status **`Polished (Pending Re-Review)`**.
6. **Final Sync (On Approval):** Mark **`Completed & Scheduled`** and sync ALL 7 files: `02`, `03` (incl. Currency Rotation), `04` (timeline + inventory/cash), `05` (knowledge/suspicion), `06` (sync snapshot), `_arc_info.md`, `_seq_info.md`.
7. **Archive Only at Arc End:** When the final episode of an Arc is approved, create `archives/arc_XX_archive.md`, update `07_arc_archives_index.md`, compact completed rows out of `02–04`, and build the next Arc's `_arc_info.md` + `_seq_info.md` beat sheets.

---

### PHASE 7 — Final Handover Output

When setup/migration is finished, reply with:
1. The clean **new workspace tree**.
2. A **Checklist Table** confirming every master file (`01–07`, `README.md`, `SKILL.md`, `_arc_info.md`, `_seq_info.md`) is populated and cross-checked.
3. Exact **Latest Episode (`Ep N`), Audio Hour, Cumulative Pure Word Count, Cash/Inventory Totals, and Secret-Lock Status**.
4. Any remaining **`[CONFLICT]` / `[TBD]` items** needing my decision before writing **`Ep N+1`**.

**Start now with Phase 1 (Deep Workspace Audit & Gap Report). Do not alter existing episode scripts.**
