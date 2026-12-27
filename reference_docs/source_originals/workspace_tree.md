# Workspace Tree Template

> **Cross-Check with Contest Details (Before Starting)**
> - Cross-check episode count, word count per episode, arc/season milestones, and submission deadlines with the official contest brief.
> - Verify genre, theme, trope, tone, and any mandatory formatting or naming rules required by the contest.
> - Confirm whether additional reference docs, trackers, or synopsis/pitch files are required for submission.
> - Replace `[Series Name]`, `[series-name]`, and `[series_name]` with your actual series details before creating folders/files.
> - Adjust the `arc_*` and `seq_*` ranges, episode counts, and active draft status to match your series plan.

```text
[Series Name]/
├── .agents/
│   └── skills/
│       └── [series-name]-showrunner/SKILL.md
├── archives/
│   ├── arc_01_archive.md
│   ├── arc_02_archive.md
│   └── arc_03_archive.md
├── episodes/
│   ├── arc_01_ep001_030/
│   │   ├── seq_1a_ep001_004/  (4 eps: ep_001..ep_004)
│   │   ├── seq_1b_ep005_008/  (4 eps: ep_005..ep_008)
│   │   ├── seq_1c_ep009_016/  (8 eps: ep_009..ep_016)
│   │   ├── seq_1d_ep017_024/  (8 eps: ep_017..ep_024)
│   │   ├── seq_1e_ep025_030/  (6 eps: ep_025..ep_030)
│   │   └── _arc_info.md
│   ├── arc_02_ep031_060/
│   │   ├── seq_2a_ep031_037/  (7 eps: ep_031..ep_037)
│   │   ├── seq_2b_ep038_045/  (8 eps: ep_038..ep_045)
│   │   ├── seq_2c_ep046_053/  (8 eps: ep_046..ep_053)
│   │   ├── seq_2d_ep054_060/  (7 eps: ep_054..ep_060)
│   │   └── _arc_info.md
│   ├── arc_03_ep061_100/
│   │   ├── seq_3a_ep061_068/  (8 eps: ep_061..ep_068)
│   │   ├── seq_3b_ep069_076/  (8 eps: ep_069..ep_076)
│   │   ├── seq_3c_ep077_084/  (8 eps: ep_077..ep_084)
│   │   ├── seq_3d_ep085_092/  (8 eps: ep_085..ep_092)
│   │   ├── seq_3e_ep093_100/  (8 eps: ep_093..ep_100)
│   │   └── _arc_info.md
│   └── arc_04_ep101_135/
│       ├── seq_4a_ep101_109/  (9 eps: ep_101..ep_109)
│       ├── seq_4b_ep110_118/  (9 eps: ep_110..ep_118)
│       ├── seq_4c_ep119_127/  (6 eps: ep_119..ep_124)  ← सक्रिय (ep_124 ड्राफ़्ट पूर्ण)
│       ├── seq_4d_ep128_135/  (योजना)
│       └── _arc_info.md
├── reference_docs/
│   ├── cmt_100h_playbook_survival.md
│   └── pocketfm_[series_name]_contest_brief.md
├── 01_story_bible.md
├── 02_continuity_tracker.md
├── 03_episode_cliffhanger_tracker.md
├── 04_timeline_and_money_ledger.md
├── 05_secrets_and_knowledge_matrix.md
├── 06_sherpa_sync_master.md
├── 07_arc_archives_index.md
└── README.md
```
