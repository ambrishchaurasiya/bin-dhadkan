# बिन धड़कन का आशिक़ — Pocket FM 100+ Hour Production Workspace

> **Status:** Active | **Latest Polished:** **`ep_003_सुबह_का_शिकंजा.md`** (`0.61 – 0.92h`, `Polished — Pending Re-Review` | Cumulative: `7,689` pure / `7,845` total) | **Next:** **`ep_004_[एपिसोड_नाम].md`**
> **Contest:** Pocket FM Writing Contest — *Deadly Mohabbat* (`सस्पेंस थ्रिलर · अलौकिक रोमांस · पुनर्जन्म नाटक · राजनीतिक षड्यंत्र थ्रिलर` | `450+` eps / `100+` Hours | Prize up to ₹2 Lakh)

## Official Series Description

> तीन सौ साल से अंधेरे में बैठी एक धड़कन आज रात लौट आने की राह देख रही है। उदयपुर के शाही महल में एक भव्य शाम, जहाँ वैदेही सिंघानिया अपने पुश्तैनी महल को नया जीवन देने वाली है, लेकिन एक रहस्यमयी युवक, देव, उसकी दुनिया में तूफान ला देता है। देव, जो पलक झपकते ही एक जगह से दूसरी जगह पहुँच जाता है और जिसके हाथों में बर्फ़-सी ठंडक है, वैदेही को एक भयानक हादसे से बचाता है। लेकिन यह बचाव सिर्फ़ एक शुरुआत है, क्योंकि देव की परछाई नहीं बनती और उसके सीने में कोई धड़कन नहीं है। क्या वैदेही इस बिन धड़कन के आशिक़ के पीछे छिपे तीन सौ साल पुराने राज़ को सुलझा पाएगी, या यह रहस्य उसे भी अपने अंधेरे में खींच लेगा?

---

## 1. Locked Series Specifications

| Spec | Locked Value |
| :--- | :--- |
| **Series Title** | **बिन धड़कन का आशिक़** (*Bin Dhadkan Ka Aashiq*) |
| **Language & Script** | **Hindi (Devanagari only)** — `ep_002+` enforces standard `।`, proper nukta (`ड़/ढ़/ज़/फ़`), `0` English tokens, `0` code-strings |
| **Voice Format** | Single-voice, novel-style flowing audio narration (**no** speaker labels, **no** quotation marks, **no** screenplay tags) |
| **Genre / Sub-Track** | Supernatural Romance × Rebirth × Mystery × Horror (*Deadly Mohabbat* Fixed DNA) |
| **Episode Filename Rule** | `ep_XXX_[एपिसोड_नाम].md` (underscores for spaces; `ep_001_पहला_झटका.md` preserved untouched) |
| **Episode Top Header** | Mandatory **4-line Hindi metadata header** (`एपिसोड / सीरीज़ / ऑडियो घंटा + अध्याय / अंदाज़`) + blank line before story |
| **Pure Story Word Target (`ep_002+`)** | **`2,500 – 2,800` pure story words** (sweet spot: `2,600 – 2,720`, excl. header & HTML/divider markers; Pocket FM allows `1,000–5,000`) |
| **Scene Structure (`ep_002+`)** | Exactly **`3` scenes** (`~800–950` words each), separated by `---` and `<!-- सीन 1 -->` / `<!-- सीन 2 -->` / `<!-- सीन 3 -->` |
| **Title Rule** | **`2–3` words**, suspenseful, Hindi Devanagari only, zero English/brackets/dashes/punctuation |
| **Audio Runtime Math** | **`140 WPM`** (`2,562` words = `18.30 min` = `0.31h`; `~3.2–3.3 eps/h`; **450+ ep saga ≈ 135–140+ h**) |
| **Audio / SFX Rules (`ep_002+`)** | `SFX = 0` (zero UI/machine SFX like *beep/click*), `ItalicSFX = 0`, `Clock = 0–1`, `Meta = 0`, `Backticks = 0` |
| **Archive Cadence** | **Arc-End Only** — keep `archives/arc_01..03_archive.md` ready as empty shells; never update `07` or `archives/` until a full Arc closes |

---

## 2. Workspace Directory Map

| Path | Purpose |
| :--- | :--- |
| [`.agents/skills/bin-dhadkan-ka-aashiq-showrunner/SKILL.md`](.agents/skills/bin-dhadkan-ka-aashiq-showrunner/SKILL.md) | Permanent Showrunner manual, Pre-Flight/Last-Seen rules, 3-Scene Engine & Phase 6 loop |
| [`01_story_bible.md`](01_story_bible.md) | Locked premise, Fixed Story DNA, Hero/Villain layers, Contest Q&A, 100h+ multi-arc roadmap |
| [`02_continuity_tracker.md`](02_continuity_tracker.md) | Active Character Map, Inner Evolution & Trust % Graph, Incident Map, Open Threads & Reconciliation |
| [`03_episode_cliffhanger_tracker.md`](03_episode_cliffhanger_tracker.md) | Per-episode pure/total words, hook, payoff, Early-Milestone Checklists, Retention Currency Rotation |
| [`04_timeline_and_money_ledger.md`](04_timeline_and_money_ledger.md) | Exact Day/time deltas, ticking clocks, Inventory & L/R Injury Snapshot, Dev Energy + Cash/Debt Ledger |
| [`05_secrets_and_knowledge_matrix.md`](05_secrets_and_knowledge_matrix.md) | Who knows what, blind spots, Suspicion %, Awakening Gate & `0% leak` hero secrets lock |
| [`06_sherpa_sync_master.md`](06_sherpa_sync_master.md) | Single copy-pasteable plain-text sync block for Sherpa / external editors / fresh chats |
| [`07_arc_archives_index.md`](07_arc_archives_index.md) | Master Arc `1..N` index + Cross-Reference Map + **Arc-End Only** policy |
| [`archives/`](archives/) | Pre-created empty shells (`arc_01_archive.md`–`arc_03_archive.md`) — populated **only** when full Arc completes |
| [`episodes/`](episodes/) | `arc_01_ep001_030`–`arc_04_ep081_100` (`100` eps: `4` `_arc_info.md`, `15` `seq_*/_seq_info.md`, `ep_001_पहला_झटका.md`); `arc_05+` (`ep_101–450+`) scaffolded after Arc 4 |
| [`reference_docs/pocketfm_bin_dhadkan_ka_aashiq_contest_brief.md`](reference_docs/pocketfm_bin_dhadkan_ka_aashiq_contest_brief.md) | Distilled 15-page contest framework + Pocket FM / Sherpa rules cross-check |
| [`reference_docs/cmt_100h_playbook_survival.md`](reference_docs/cmt_100h_playbook_survival.md) | Distilled 28-page 100-hour retention & villain-chain playbook |
| [`reference_docs/source_originals/`](reference_docs/source_originals/) | Original contest PDFs (`Resources` + `100h deck`), original `workspace_tree.md`, and raw `ep1_original_source.md` |
| [`scripts/count_words.ps1`](scripts/count_words.ps1) | Phase 5 Automated Verification Gate (`pwsh` on Mac/Linux, PowerShell 5.1 on Windows) |

---

## 3. 4-Step Quick Workflow (For Every New Episode `Ep N+1`)

1. **Pre-Flight + Last-Seen:** Read `05`, `04`, `02`, `06`, active `_seq_info.md`, ending of `Ep N`, **plus actual last-seen scene file** of every returning parallel character/location. Check `07` only if pulling an older Arc thread.
2. **Draft:** Save `ep_XXX_[एपिसोड_नाम].md` with the 4-line Hindi header + **`3` scenes** (`<!-- सीन 1/2/3 -->` & `---`), `2,500–2,800` pure words, `0%` secret leak, audio-first cliffhanger inside Scene 3.
3. **Automated Verification Gate:** Run `powershell -ExecutionPolicy Bypass -File "scripts/count_words.ps1" -Path "<episode_path>"` — fix every flag until clean; log **`Draft Complete (Pending Review)`** in `03` and `_seq_info.md`.
4. **Review, Polish & Final Sync:** Apply review polish → re-run verification script → mark **`Completed & Scheduled`** → auto-sync **`02`, `03`, `04`, `05`, `06`, `_arc_info.md`, `_seq_info.md`** (+ `01` if new canon). Archive to `07` / `archives/` **only when an entire Arc ends**.
