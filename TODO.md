# Laku — Development TODO

v1.1 · 2026-12-27 · Documentation Root

## 1. Current Focus

- Active Phase: Phase 1A
- Next Milestone: M09 — Visual Review & UI Verification (not started)
- Active Tasks: None.
- Next Recommended Task: LAKU-036, pending Rei's explicit authorization.
- Demo First sequence: B07 complete; M08 closed after [PR #17](https://github.com/aqilareindra/Laku/pull/17) merged into `develop` as `9fc51f6`.
- Pending Reviews: Physical TalkBack remains NOT VERIFIED.
- Blockers: None for B07 closeout.
- Implementation Approval: LAKU-036 through LAKU-040 remain TODO, unassigned and unauthorized. The B07-only AG17 exception expired.
- Last Updated: 2027-01-01

M01 closed on 2026-12-29. Both entry points build, gallery isolation is verified, and Rei accepted the sample on device. LAKU-005 and LAKU-006 closed on 2026-12-29 after PR #9 and PR #10 respectively merged into `develop`. M02 closed on 2026-12-29 after Rei accepted all four authentication previews on POCO M7 Pro and PR #11 merged into `develop`.

M03 closed on 2026-12-29 after PR #12 merged into `develop`. Rei confirmed the correct active tab and reachable final content in each of the five main previews on POCO M7 Pro.

M05 closed on 2026-12-30 after PR #13 merged into `develop` as `0eecd4b`. Rei confirmed all grouped physical acceptance checks on POCO M7 Pro for LAKU-020 through LAKU-023: independent gallery access, Android Back, keyboard, scrolling, original answer consistency, read-only original during revision, inert actions and no crashes or overflow. LAKU-001 through LAKU-014 and LAKU-020 through LAKU-023 are DONE: 18/40 implementation tasks, 13/32 prototype frames (40.63%) and 4/18 milestones complete (M01, M02, M03, M05). The gallery has 14 entries including the theme sample. Physical TalkBack remains NOT VERIFIED. Phase 1A remains active.

M04 closed on 2026-12-30 after PR #14 merged into `develop` as `863f43b`. LAKU-015 through LAKU-019 are DONE: 23/40 implementation tasks, 18/32 prototype frames (56.25%) and 5/18 milestones complete (M01, M02, M03, M04, M05). The gallery has 19 entries including the theme sample. Phase 1A remains active. B05 (M06, LAKU-024 through LAKU-029) is TODO, unassigned and unauthorized; every subsequent task still requires Rei's explicit authorization. Physical TalkBack remains NOT VERIFIED. The B04-only AG17 exception expired on batch completion.

M06 closed on 2026-12-31 after Rei accepted all seven B05 previews and [PR #15](https://github.com/aqilareindra/Laku/pull/15) merged into `develop` as `c178d55`. LAKU-024 through LAKU-029 are DONE: 29/40 implementation tasks, 25/32 prototype frames (78.13%) and 6/18 milestones complete. The gallery has 26 entries including the theme sample. The B05-only AG17 exception expired on completion.

M07 closed after Rei accepted frames 7560 and 8814, including the 8522 regression, and [PR #16](https://github.com/aqilareindra/Laku/pull/16) merged into `develop` as `9b11779`. LAKU-001 through LAKU-031 are DONE: 31/40 implementation tasks, 27/32 prototype frames (84.38%) and 7/18 milestones complete. The gallery has 28 entries including the theme sample. Phase 1A remains active.

M08 closed on 2027-01-01. Implementation `9bfc318` and correction `2af72a6` merged via PR #17 into `develop` as `9fc51f6`. Documentation Guard PASS on the corrected HEAD; local Flutter tests 756/756 PASS. LAKU-032 through LAKU-035 are DONE: 35/40 implementation tasks, 32/32 prototype previews (100%), and 8/18 milestones complete. The gallery has 33 entries including the theme sample across nine categories. Rei accepted all five exam previews on POCO M7 Pro 5G, including corrected 6607 and 6997 and the approved visual and accessibility deviations. Physical TalkBack remains NOT VERIFIED. Phase 1A remains active; M09 requires separate authorization.

The coordinator assigns tasks and maintains this summary. Rei coordinates until a permanent project manager is assigned. For concurrent assignments, list one row per active task under Active Tasks: `Task ID | Assignee | Status`. Each §5 task entry is authoritative for its status and evidence.

**Reference key** — AG = AGENTS, UF = USER_FLOW, UI = PRD, F/J/K/L = DESIGN_SYSTEM, A/B/DEP/QA = ARCHITECTURE. Under §5, each task heading is its objective. Use the shared checks in §§2–3 plus the task’s Verify line.

## 2. Task Conventions

### Start and resume

Use the loaded authoritative [AGENTS.md](AGENTS.md) while current (AG1–AG20). Resolve Flutter paths from Application Root and project documents from Documentation Root (AG7). Check relevant worktree branches, HEADs, local changes and documentation sync (AG43). Report remote sync as unverified without current evidence.

Read Current Focus, the assigned task, its direct dependencies and applicable criteria. Open only relevant specification headings. Reconcile progress with Git, source, tests and the last handover. Resolve conflicting evidence before resuming. Inspect only relevant design frames in read-only mode (AG21–AG29).

- IDs are permanent. Search for `#### LAKU-xxx`. Assign the next unused number only to approved new work. Keep IDs when moving tasks. Never recycle them.
- Confirm explicit phase and task approval separately. Assignment alone grants no implementation permission. Use Plan for inspection and Build for authorized edits.
- Keep one testable outcome per task. Split independent or risky changes with approval. Default to one task per agent or assignment. Independent authorized tasks may run in parallel. Batches require explicit approval. Verify each item before the next and stop at the approved boundary.
- Before starting, confirm DONE and supporting evidence in every direct dependency’s entry. Use valid IDs and avoid cycles. Pause dependent work on blockers. Routine waiting stays TODO.
- Follow Rei’s instructions, current authorization, blockers, weekly target and milestone, then select ready tasks by priority and listed order. Recommend the next task and wait.
- P0 = critical build, runtime or demo blocker. P1 = primary demo work. P2 = required supporting work. P3 = optional polish. Priority never waives prerequisites or acceptance criteria.

### Status and evidence

| Status | Use when |
|---|---|
| TODO | Work has not started. |
| IN_PROGRESS | Authorized work is underway, including fixes after review. |
| PENDING_REVIEW | Implementation awaits mandatory checks or review. |
| BLOCKED | A concrete impediment prevents progress. Record the cause and next action. |
| DONE | The definition of done below is satisfied. |

- **Coordinator:** Set **Assignee** when allocating work, coordinate parallel tasks and resolve conflicting assignments. Only the coordinator updates Current Focus, including global reviews, blockers, next task and date. Record phase approval only when explicit.
- **Assigned developer or authorized agent:** Update only your assigned entries. Record actual status and verification results. Add **Pending Review** for outstanding reviews or checks, **Blocker** for impediments and **Next Action** as needed. Preserve other contributors’ updates.

Add fields only when needed. Keep **Evidence** to 1–3 lines of actual results and reviewed frame IDs where relevant. Include skipped checks and reasons. Distinguish pre-existing issues from regressions. Keep logs and secrets out.

In read-only mode report proposed updates, then reconcile them in the next authorized write before starting dependent work. Report in Indonesian per AG54–AG60. Provide the English handover in chat when AG57 applies.

### Definition of done

Apply AG47–AG53 and [ARCHITECTURE.md](docs/ARCHITECTURE.md) QA7–QA17. Each Verify line adds task-specific checks to QA15. Confirm the objective, acceptance criteria, scope, design, architecture, applicable product rules and accessibility. Require successful mandatory checks, no new analyzer issues, unresolved in-scope regressions, crashes or overflow in tested scenarios. Resolve deviations or obtain approval. Record evidence before DONE. Direct completion is allowed when no review remains.

- For changed Dart files, format only affected files, run `flutter analyze` and `flutter test`. For dependency changes run `flutter pub get` and review the lockfile. Run relevant integration scenarios as they become available. Build a debug APK at milestone boundaries and for major or platform changes.
- For UI, apply QA11–QA14 and the shared criteria below. A pending required device check means PENDING_REVIEW. A milestone closes when all listed tasks are DONE and its exit criteria pass.
- **Application:** Branch `feat/*` or `fix/*` from `develop` and target `develop` by PR. Leave application changes uncommitted until all mandatory application checks pass (AG38–AG46).
- **Routine progress:** While application checks are pending, record the actual status (e.g. PENDING_REVIEW or BLOCKED). Do not mark the task DONE. Authorized progress may be committed separately on `docs` after ownership, synchronization and documentation checks (AG43, AG46, AG56). Never force-push progress.
- **Reviewed documentation:** Obtain approval, use a temporary linked worktree on `docs-update/*` based on `docs` and target `docs` by PR (AG39, AG59).
- Push, PR creation and merge each require explicit authorization in every workflow.
- Fix in-scope issues and retest affected consumers. Ask before adding tasks, changing dependencies, priorities, scope, specs or packages. Preserve completion history for later revisions. Use this file and Git without extra tracking files.

## 3. Phase 1 Scope

**Week-one target · Phase 1A.** Reproduce 30 screen frames and two password recovery panels in Android Flutter. Use Material 3 light, Indonesian copy, static sample data, scrolling and a debug gallery. The target describes scope, without a delivery estimate. Lecturer review is pending.

**Deferred.** Product navigation, validation, app state management, interactive map gestures, scoring, timers, progress rules and repositories belong to later phases. Defer go_router and flutter_riverpod until needed. Exclude backend, persistence, real authentication, admin tools, push delivery and certificate issuance. No new destinations or redesigns.

### Shared UI acceptance criteria

- Frame numbers refer to [SCREEN_SPEC.md](docs/SCREEN_SPEC.md) and FigCraft page 1, “Laku / Android • Material 3”, in `tes Laku design system.figcraft`. Use [DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) for approved adjustments, tokens and layout. UF references point to [USER_FLOW.md](docs/USER_FLOW.md). See [PRD.md](docs/PRD.md) §§2, 4–6 for product intent. Limit work to the current phase.
- Render native Flutter widgets with approved assets. Reuse matching components and consistent sample content. Preserve Indonesian labels and visual states. Keep product actions inert. Do not replace layouts with screenshots or invent assets.
- Register each screen, variant and overlay independently in the gallery under its category with name and frame ID. Use shared widgets for related variants. A component reference does not add another gallery entry.
- Compare with FigCraft at 390 × 844 where applicable. Record deviations. Test relevant widths, text wrapping, scrolling, keyboard, contrast, insets and 48 × 48 dp touch targets. Preserve system UI. Show only the specified navigation chrome.

## 4. Milestone Overview

| ID | Required tasks | Frames | Demo goal |
|---|---|---:|---|
| M01 | LAKU-001–LAKU-004 | 0 | Launch the debug gallery with a theme sample. |
| M02 | LAKU-005–LAKU-008 | 4 | Inspect Login, Register and both recovery panels. |
| M03 | LAKU-009–LAKU-014 | 5 | Inspect each of the five main destinations from the gallery. |
| M04 | LAKU-015–LAKU-019 | 5 | Inspect Jaringan, its map, node panel and two reading states. |
| M05 | LAKU-020–LAKU-023 | 4 | Compare the original response, submission, discussion and revision. |
| M06 | LAKU-024–LAKU-029 | 7 | Show a quiz, both outcomes, explanation and completion. |
| M07 | LAKU-030–LAKU-031 | 2 | Compare the completed roadmap and available challenge with the locked project. |
| M08 | LAKU-032–LAKU-035 | 5 | Inspect the exam, static timer and outcomes. |
| M09 | LAKU-036–LAKU-040 | 0 | Demonstrate all 32 previews on the POCO M7 Pro. |

## 5. Implementation Tasks

### M01 — Foundation & Design System

**Exit criteria** — Both entry points build. Review the sample on device and confirm gallery isolation.

#### LAKU-001 — Verify Project Baseline

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: None
- References: AG7–AG8, AG12–AG15, AG43, AG45, DEP8
- Accept: Confirm Application Root and authoritative Documentation Root. Report each worktree’s branch, HEAD and local changes, availability of all seven authoritative documents, Flutter and Dart SDK requirements and installed versions, starter app structure, `pubspec.yaml` and FigCraft MCP access to Login frame 7916 and relevant design masters.
- Verify: Read-only Plan mode. Check registered worktrees, status, staged and unstaged diffs and untracked files in both roots. Inspect SDK versions and report blockers without editing, installing or branching.
- Evidence: Baseline inspection found both worktrees clean and remote-synchronized: `develop` @ `febd49f` and `docs` @ `17dc9db`; all seven authoritative documents were available. Flutter 3.47.7 stable/Dart 3.13.5 met project constraints; NDK 28.2.13676358, starter structure, `pubspec.yaml` and lockfile were inspected.
- Evidence: FigCraft Login 7916 (390×844) and component sets 774, 816, 903 and 952 were inspected. Analyze, test, build and runtime checks were intentionally skipped because they were outside this read-only baseline task.

#### LAKU-002 — Configure Flutter UI Foundation

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-001
- References: B4–B5, DEP3–DEP5
- Accept: Replace the counter with a minimal Material 3 light root in lib/main.dart and lib/app/app.dart. Keep the starter test aligned. No router or extra packages.
- Verify: Launch the normal entry point and smoke-test the root.
- Evidence: Minimal Material 3 light root implemented; starter counter removed, widget tests updated and no dependency changes. Dart format passed, `flutter analyze` clean, two widget tests passed.
- Evidence: Normal entry point verified on POCO M7 Pro 5G; manual visual review and relevant accessibility checks passed, including 320 dp and 200% text scaling, with no observed crashes or overflow. Manual TalkBack was not performed.
- Evidence: Application commit `8d8e52f` merged via PR #6 into `develop` @ `1e2111f`; Documentation Guard passed. Post-merge source integrity and synchronization verified.

#### LAKU-003 — Implement Core Design System

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-002
- References: B2, F1–F10, J1–J5, K1–K7, L1–L7
- Accept: Centralize required colors, typography, spacing, sizes, radii and elevation. Apply the theme, check Figtree 400/600/700 licensing and follow F9 for local fonts or fallback and defer unused components.
- Verify: Compare representative token values with masters and test inherited styles.
- Evidence: FigCraft 4/296, 11, 18, 25 and masters 763, 805, 866, 915, 1259, 1735, 1822 matched 38 Light source roles plus F1 `onError`, `onErrorContainer` and `inversePrimary`, 15 typography slots and 41 Scale tokens. Format and analyzer passed; all 12 tests passed, including inheritance, semantics, contrast and 32 width/scale combinations; debug APK built with all four assets byte-verified.
- Evidence: Static Figtree 400/600/700 and OFL 1.1 matched googlefonts/figtree at `032dfa7fe219ef3a02890d6d3add84eacc9aebfe`; isolated raster checks on POCO M7 Pro 5G (Android 16) matched each TTF and differed from system fallback. Rei’s physical review on POCO M7 Pro 5G passed visual, background, centered label, readability and tap checks without unexpected interaction, clipping, overflow or crash.
- Evidence: ADB denied `INJECT_EVENTS`; physical verification passed separately. Manual TalkBack was not tested. Application commit `c4fa9c8` merged via PR #7 into `develop` as merge commit `a9b7d29` (parents `1e2111f` and `c4fa9c8`); required Laku Documentation Guard CI passed. Post-merge local `develop` matched `origin/develop`, and its tree verified against the approved PR head with no unexpected changes.

#### LAKU-004 — Implement Development Preview Gallery

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-003
- References: AG21–AG29, QA11–QA15
- Accept: Use lib/main_preview.dart with a debug-only registry under lib/dev/preview/. Group by category, show names and IDs, support full-screen inspection and gallery return outside product UI. Start with a theme sample.
- Verify: Run flutter run -t lib/main_preview.dart and the normal target separately. Verify return, debug isolation and both builds.
- Evidence: Local app commit `25eb900` adds the debug gallery, categorized lazy builders with unique IDs, full-screen inspection and one theme sample. Format and analyzer passed. All 28 tests passed, including semantics, contrast and touch targets across 16 width and text scale combinations.
- Evidence: Both debug APKs built and ran separately on POCO M7 Pro 5G (Android 16). The normal APK was preserved outside `build/` and contained no preview registry or gallery. The profile preview showed only the debug restriction message.
- Evidence: Rei accepted the visuals and confirmed the sample opened and both the back arrow and Android Back gesture returned to the gallery without crashes, freezes, clipping or visible overflow. Manual TalkBack and release build were not tested.
- Evidence: Application PR #8 merged into `develop` as merge commit `d3bce05` (parents `a9b7d29`, `25eb900`); the merged tree matches reviewed feature `25eb900`, and local and remote `develop` are synchronized.

### M02 — Authentication UI

**Exit criteria** — All four previews fit short screens and preserve panel backgrounds.

#### LAKU-005 — Build Authentication UI Components

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-004
- References: K1–K7, L5, B5 · Component sources: 7916, 7945
- Accept: Share matching field, password, button and header styles. Keep auth-only widgets local. Render required states without form rules.
- Verify: Widget-test layout, focus appearance and touch targets.
- Evidence: Added shared authentication field and password widgets, filled/text buttons, and source-spaced headers under `lib/features/auth/widgets/`. Integrated component examples into Theme Sample without adding a gallery entry or changing normal app imports. Phase 1A keeps error, loading and success states presentational without auth flow or form rules.
- Evidence: Targeted read-only FigCraft review against frames 7916 and 7945 and authentication masters confirmed the 4 dp label-to-value spacing, left alignment, 20 dp loading ring with 8 dp gap, registration password helper override, and button label and size overrides.
- Evidence: Rei confirmed on POCO M7 Pro 5G: component rendering, actual field focus appearance, keyboard visibility and scrolling, and loading indicator animation PASS; no visible overflow reported. This is user-confirmed physical evidence, not independent device verification, and it predates the corrected Email icon.
- Evidence: The Theme Sample default Email field uses the trailing `Icons.mail_outline` fallback with the `Email` semantic label, preserving error and success overrides and keeping generic fields free of email-specific behavior. Automated widget assertions verify the 24 dp icon, primary color, alignment and semantics; this automated verification of the corrected icon is separate from the prior physical review. Material Icons remain a disclosed fallback where source icon licensing is unverified. The gallery regression assertion that `Galeri pratinjau` is absent after opening Theme Sample is restored.
- Evidence: Formatting, `flutter analyze --no-pub`, `git diff --check`, and all 50 tests passed. Documentation Guard passed. PR #9 merged into `develop` as merge commit `403af611d0e03a25cebe9154d3ec593886f39e34` from reviewed head `a402282959bef3916c0836558a1c4820fc21d7c8`; integrated tree matches the reviewed head.

#### LAKU-006 — Render Login

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-005
- References: UF-01, L5 · FigCraft: 7916
- Accept: Show identity, email, password, Masuk, Daftar and recovery affordances. Preserve all verified elements.
- Verify: Compare spacing and keyboard clearance on a short screen.
- Evidence: Static Login matches the 390 × 844 layout of FigCraft 7916 and opens independently from a lazy entry under Autentikasi. Shared fields now align hints, input and caret 4 dp below the label. Hints wrap at 200% text scale while input stays single-line and passwords stay masked. Material Icons remain the fallback because source icon licensing is unverified.
- Evidence: Formatting and `git diff --check` passed, analyzer reported no issues and all 76 tests passed, including 320 × 568 keyboard clearance, semantics, contrast and touch targets. Rei approved the latest debug preview visually on POCO M7 Pro 5G (384 × 853 dp). Manual accessibility checks were not reported.
- Evidence: Laku Documentation Guard passed on reviewed commit `52b0faf7b87571640f29f07abd2dfa5ac8866539` (run 52494328250). PR #10 merged into `develop` on 2026-12-29 as `c69e38c53e06f28ad5ac6beeb71c0c7f00a96c92`. The merged tree matches the reviewed commit.

#### LAKU-007 — Render Register

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-005
- References: UF-01, L5 · FigCraft: 7945
- Accept: Show full name, email, password, confirmation, visibility icons, eight-character guidance and both account actions.
- Verify: Check the last field and action remain reachable with the keyboard.
- Evidence: Compared Register 7945 and Login 7916 with FigCraft at 390 × 844. Register shares the Login layout and inert actions, masks both passwords and insets the helper by 16 dp. Widget tests verified focus order, semantics, contrast, touch targets and access to confirmation and actions with the keyboard at 320 × 568.
- Evidence: Rei accepted Register, the Login regression check, keyboard and scrolling on POCO M7 Pro, including the Material Icons fallback. Physical TalkBack: NOT VERIFIED (not part of the reported device checks).
- Evidence: B01 formatting, analyzer, Git diff checks, 111 Flutter tests and both debug APK builds passed. Laku Documentation Guard passed on reviewed head `277c9d24a9493d49623d6856fd7bdc97da76f651`. PR #11 merged into `develop` as `3e39da178c74156ca9ff89176fd542ef8a50b848` with the same tree.

#### LAKU-008 — Preview Password Recovery Panels

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-006
- References: UF-01, L5 · FigCraft: 8442, 8450
- Accept: Show request and check-email panels independently over Login with the reference backdrop. Respect available space. No email dispatch.
- Verify: Compare 358 × 288 and 358 × 220 reference panels. Check insets and inaccessible background controls.
- Evidence: Compared independent static panels 8442 (358 × 288) and 8450 (358 × 220) over Login 7916 with FigCraft at 390 × 844. Widget tests verified single keyboard inset handling, scrolling and isolation of background gestures, focus and semantics. No email is sent.
- Evidence: Rei accepted both panels, keyboard, scrolling and background isolation on POCO M7 Pro, including the Material Icons fallback and the 8450 scrim inferred from 8442 `swapOverlay`. Physical TalkBack: NOT VERIFIED (not part of the reported device checks).
- Evidence: B01 formatting, analyzer, Git diff checks, 111 Flutter tests and both debug APK builds passed. No integration scenarios were available in Phase 1A. Laku Documentation Guard passed on `277c9d2`. PR #11 merged into `develop` as `3e39da178c74156ca9ff89176fd542ef8a50b848` with the reviewed tree.

### M03 — Main Screens UI

**Exit criteria** — Each preview shows the right active tab and reachable final content.

#### LAKU-009 — Build Main Layout & Navigation UI

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-004
- References: UF-02, L1–L3, L6 · Component sources: 7974, 3849, 8473, 8522, 8568
- Evidence: MainScaffold, master 1592. Independent harness passed all five static selections, order, insets, scrolling and FAB clearance at 320/360/390/412/599/600/839/840 dp, scales 1 and 2. Format passed, analyzer clean, 127 tests passed before dependent work.
- Evidence: Rei’s B02-only AG17 exception allowed sequential LAKU-010 through LAKU-014 while only the grouped device review was pending. Rei accepted all five active destinations, gallery access and Android Back on POCO M7 Pro. LAKU-009 closed first.
- Evidence: Laku Documentation Guard passed on `44037cb` (run 52562289890). PR #12 merged into `develop` as `6940b02` (parents `3e39da1`, `44037cb`). The merged tree matches the reviewed head.
- Accept: Share scaffold, padding and insets. Set Beranda, Roadmap, Forum, Proyek or Profil active by parameter. Show one adaptive bar or rail without routing.
- Verify: Preview all five selections around 600 dp. Check order and content clearance.

#### LAKU-010 — Render Home V2

- Status: DONE
- Assignee: Rei
- Evidence: 7974 passed gallery, responsive layout, action position and category spacing checks. Rei confirmed the Home content and Alamat IP at 20% on POCO M7 Pro and accepted temporary `Icons.router` at the reference size pending verified export rights for master 3879.
- Priority: P1
- Depends on: LAKU-009
- References: UF-02, L6 · FigCraft: 7974
- Accept: Show greeting, notification, profile image, Lanjut Belajar with Alamat IP at 20%, five categories and Beranda active.
- Verify: Compare card hierarchy and category wrapping with V2.

#### LAKU-011 — Render Explore

- Status: DONE
- Assignee: Rei
- Evidence: 3849 passed 18 targeted tests including Roadmap selection, action clearance and focus at 320 dp with 2x text. Rei accepted L1 navigation on POCO M7 Pro and confirmed keyboard access and scrolling to the full interest-test action.
- Priority: P1
- Depends on: LAKU-009
- References: UF-02, L1 · FigCraft: 3849
- Accept: Show search, filters, categories and Tes Minat Bakat. Apply approved Roadmap navigation chrome despite its absence in the frame. Omit unconfirmed tabs.
- Verify: Scroll to the final action and check clearance above the bar.

#### LAKU-012 — Render Forum Home

- Status: DONE
- Assignee: Rei
- Evidence: 8473 uses the three source threads and six shared topic filters. 54 cumulative preview tests passed including two filter rows at 390 dp and final comment clearance above the FAB. On POCO M7 Pro, Rei accepted three filter rows and the native FAB shadow and confirmed scrolling reveals the last thread and engagement controls without obstruction.
- Priority: P1
- Depends on: LAKU-009
- References: UF-07, L6 · FigCraft: 8473
- Accept: Show Diskusi Umum, search, six filters, threads, save, support, comments and add control. Keep Forum active.
- Verify: Check two filter rows where space permits and final thread clearance below the floating button.

#### LAKU-013 — Render Locked Project Home

- Status: DONE
- Assignee: Rei
- Evidence: 8522 passed 18 targeted tests including four lock cues, exact message, available alternative, reference spacing and scrolling. Rei confirmed the locked project and requirements on POCO M7 Pro and accepted the inset tab underline and temporary `Icons.router` in place of 3879.
- Priority: P1
- Depends on: LAKU-009
- References: UF-05, L6 · FigCraft: 8522
- Accept: Show Tantangan and Proyek Saya. Lock Simulasi Jaringan Lab Kampus with “Selesaikan seluruh kompetensi Jaringan.” Keep Proyek active.
- Verify: Check lock cues, message wrapping and final card visibility.

#### LAKU-014 — Render Profile Home

- Status: DONE
- Assignee: Rei
- Evidence: 8568 passed statistics, six menu rows, Edit Profil size and last menu reachability checks. Rei confirmed the statistics and access to all menus on POCO M7 Pro (Android 16).
- Evidence: B02 formatting, analyzer, 219/219 Flutter tests and both normal and preview debug APK builds passed. No Phase 1A integration scenarios were available.
- Evidence: Compared 7974, 3849, 8473, 8522 and 8568 with FigCraft at 390 × 844. Rei accepted all five previews on device, including K5 Material Icons and the deviations above. No crashes, overflow or unintended interactions observed. Physical TalkBack: NOT VERIFIED.
- Priority: P1
- Depends on: LAKU-009
- References: UF-08, L6 · FigCraft: 8568
- Accept: Show identity, statistics, Edit Profil, Karier Saya and Pembelajaran with all verified menu items. Keep Profil active.
- Verify: Check long labels and scroll to the last menu item.

### M04 — Roadmap & Learning Materials UI

**Exit criteria** — Native nodes, connectors, panel and both material variants match the references.

#### LAKU-015 — Render Roadmap Overview

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-004
- References: UF-03, L6 · FigCraft: 3852
- Evidence: `RoadmapOverviewScreen` implemented with static preview, gallery access and widget tests. Physical acceptance by Rei on POCO M7 Pro completed on 2026-12-30 for 3852. Application commit `247c8b2` pushed; PR #14 merged into `develop` as `863f43b`. Physical TalkBack NOT VERIFIED.
- Accept: Show Jaringan level, duration, modules, skills, prerequisites, certificate conditions and Lanjut Belajar without main navigation.
- Verify: Inspect hierarchy and reach the final action by scrolling.

#### LAKU-016 — Build Roadmap Visual Components

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-004
- References: DEP6–DEP7, L7 · Component sources: 3855
- Evidence: Reusable roadmap components implemented for four node states with separate connector painter and contrast tests. Physical acceptance on POCO M7 Pro completed by Rei on 2026-12-30. Application commit `247c8b2`; PR #14 merged into `develop` as `863f43b`. Physical TalkBack NOT VERIFIED.
- Accept: Render reusable nodes and verified states for locked, available, in-progress and completed competencies. Separate connector drawing from labels and controls.
- Verify: Inspect each state, label contrast and solid sequence versus dashed prerequisite lines.

#### LAKU-017 — Render Static Roadmap Canvas

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-009, LAKU-016
- References: DEP6–DEP7, L7 · FigCraft: 3855
- Evidence: Static roadmap canvas implemented with corrected final sequence `Pemecahan masalah → Tantangan akhir → Proyek akhir: LAN → Ujian akhir → Sertifikat Jaringan → Akhir jalur Jaringan`. Physical acceptance by Rei on POCO M7 Pro completed on 2026-12-30 for 3855, including corrected ordering and connector endpoints. Application commit `247c8b2`; PR #14 merged into `develop` as `863f43b`. Physical TalkBack NOT VERIFIED.
- Accept: Use Stack, Positioned and CustomPainter with map-space coordinates separate from node content and paths. Keep Roadmap active and gestures deferred.
- Verify: Compare initial viewport, connector endpoints and clipping. Optional gallery-only full map if source is complete.

#### LAKU-018 — Preview Competency Node Detail

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-017
- References: UF-03, L7 · FigCraft: 3858
- Evidence: Competency node detail modal implemented over reused roadmap with isolated background. Physical acceptance by Rei on POCO M7 Pro completed on 2026-12-30 for 3858. Application commit `247c8b2`; PR #14 merged into `develop` as `863f43b`. Physical TalkBack NOT VERIFIED.
- Accept: Show Alamat IP over the reused map with status, objective, prerequisites, duration, counts, close and continue controls.
- Verify: Check backdrop, blocked background and single bottom inset.

#### LAKU-019 — Render Learning Material Variants

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-004
- References: UF-03, L4, control 5267 · FigCraft: 3861, 3864
- Evidence: Independent 60% and 80% gallery previews share one scrolling article layout; product controls remain inert. Rei accepted both frames on POCO M7 Pro on 2026-12-30. Physical TalkBack NOT VERIFIED. Application commit `247c8b2`; PR #14 merged into `develop` as `863f43b`.
- Accept: Share one scrolling article layout. Show 60% with Mulai Kuis disabled and 80% with 5265 disabled and 5267 labeled Mulai Uji Pemahaman. Keep completion independent of read percentage.
- Verify: Inspect both previews, article end and action reachability without fixed article height.

### M05 — Understanding & Discussion UI

**Exit criteria** — The original answer remains consistent across four independent previews.

#### LAKU-020 — Render Understanding Answer

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-004
- References: UF-04, L5 · FigCraft: 6289
- Evidence: Format, analyzer and 291/291 Flutter tests passed; both debug APKs built. 6289 at 390×844: DEVIATION (K5 icon fallback, editor line wrap, 2 dp information offset). Eight widths, enlarged text, keyboard inset and inert actions verified; 14 registry entries include the theme sample (10 prior + 4 B03). Rei confirmed grouped POCO M7 Pro acceptance. Physical TalkBack NOT VERIFIED.
- Evidence: Application commit `d1d08c6` via PR #13, merged into `develop` as `0eecd4b`; merge tree matches reviewed tree and Documentation Guard passed. M05 closes: original answer is consistent across all four independent previews. B03 AG17 exception expired.
- Accept: Show the IP conflict question, guidance, editor, draft indicator, static count, question minimum and Kirim Jawaban. No scoring.
- Verify: Check long prompt wrapping and editor clearance.

#### LAKU-021 — Render Submitted Answer

- Status: DONE
- Evidence: Format, analyzer and 291/291 tests passed; both debug APKs built. 6430 at 390×844: PASS for native CustomPainter medal (local 5628 geometry, no imported assets), timestamp, shared response, wrapping and button order; K5 back icon. Rei confirmed grouped POCO M7 Pro acceptance, original answer consistency and gallery return. Physical TalkBack NOT VERIFIED. PR #13 merged as `0eecd4b`.
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-020
- References: UF-04, L6 · FigCraft: 6430
- Accept: Show confirmation, example timestamp, original response, Lihat Diskusi and Lanjut Belajar.
- Verify: Compare the response with the shared sample and check action wrapping.

#### LAKU-022 — Render Understanding Discussion

- Status: DONE
- Evidence: Format, analyzer and 291/291 tests passed; both debug APKs built. 6471 at 390×844: DEVIATION (K5 icons, line breaks, Nadia 4 dp higher). Both replies, four disabled 48 dp controls and final action reachable including 320×568 at 2×. Rei confirmed grouped POCO M7 Pro acceptance, final participant, controls, scrolling and independent gallery access. Physical TalkBack NOT VERIFIED. PR #13 merged as `0eecd4b`.
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-021
- References: UF-04, L6 · FigCraft: 6471
- Accept: Show prompt, Jawaban Saya, participant replies, support, comments, Tambahkan Revisi and continue. Keep this separate from general Forum.
- Verify: Check original answer consistency and reach the final reply.

#### LAKU-023 — Render Reflection Revision

- Status: DONE
- Evidence: 6512 at 390×844: DEVIATION (K5 icons, original card 4 dp taller). Separate editable note, read-only original, static count and keyboard clearance verified through 2×. Format, analyzer and 291/291 tests passed, including 320×568 and 600×568; both debug APKs built and normal entry point isolation checked. Rei confirmed grouped POCO M7 Pro acceptance, revision separation, temporary editing, keyboard, scrolling, inert actions and gallery return. Physical TalkBack NOT VERIFIED. PR #13 merged as `0eecd4b`.
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-020, LAKU-021
- References: UF-04, L5 · FigCraft: 6512
- Accept: Preserve the read-only original beside a separate Pemahaman Baru editor, count, save and cancel actions.
- Verify: Check original content and editor fit with enlarged text. No persistence.

### M06 — Quiz & Competency Completion UI

**Exit criteria** — Only the passed result offers an explanation. All seven frames open independently.

**Closed 2026-12-31.** Both exit criteria passed in widget tests and Rei confirmed them on POCO M7 Pro 5G. All six tasks are DONE. Physical TalkBack remains NOT VERIFIED.

#### LAKU-024 — Render Quiz Introduction

- Status: DONE
- Assignee: Rei
- Physical acceptance: Rei accepted this preview on POCO M7 Pro 5G on 2026-12-31, including minor visual and responsive differences. Physical TalkBack remains NOT VERIFIED.
- Evidence: 5878: 390 x 844 Flutter/FigCraft comparison exposed missing local-network illustration and control styling differences; both actions and the approved time estimate are present.
- Refinement: 5878 PASS. Added compact 358 x 160 local network diagram, restored filled 5944 and outlined 5946, kept approved "Estimasi 15 menit", 20 questions and threshold 80. Native router details and some label baselines differ by a few dp. Diagram labels scale with the drawing and have a spoken description.
- Priority: P1
- Depends on: LAKU-004
- References: UF-04, L6 · FigCraft: 5878
- Accept: Show instructions, threshold 80, start and study-again actions.
- Verify: Check threshold and visual state of control 5944.

#### LAKU-025 — Render Quiz Question

- Status: DONE
- Assignee: Rei
- Physical acceptance: Rei accepted this preview on POCO M7 Pro 5G on 2026-12-31, including minor visual and responsive differences. Physical TalkBack remains NOT VERIFIED.
- Evidence: 3867: 390 x 844 Flutter/FigCraft comparison completed. Approved 8.8.8.8 selection and 10% progress; control positions and text differ. Targeted tests: 32 matrix cases plus one capture check before the semantics-only correction; 32 matrix cases passed again. Visual disposition remains open.
- Recovery 2026-12-31: 3867 PASS at 390 x 844 for the approved fixture. Restored 8 dp action gap, 48 dp radio slots, neutral track and centered primary caption. Flutter with Material Icons and Figtree matches the button positions; caption 2 dp higher. Rei approved 8.8.8.8 selected and 10% (2/20), no correctness cue. Analyzer clean; 35 checks passed including the 32 width/scale cases, semantics, inert selection, target and contrast checks. Flutter's 1x Figtree sampler flagged blended edge pixels on two labels; solid test glyphs and WCAG luminance of actual theme pairs passed. Only grouped physical review remains.
- Priority: P1
- Depends on: LAKU-004
- References: UF-04, L4 · FigCraft: 3867
- Accept: Show question number, progress, prompt, choices, sample selection and question controls. Keep matching parts reusable.
- Verify: Check choice wrapping and move controls into scroll flow when space is tight.

#### LAKU-026 — Render Quiz Review

- Status: DONE
- Assignee: Rei
- Physical acceptance: Rei accepted this preview on POCO M7 Pro 5G on 2026-12-31, including minor visual and responsive differences. Physical TalkBack remains NOT VERIFIED. Rei explicitly accepted the 48 dp tiles and additional non-color cues.
- Evidence: 5950: draft retained; 390 x 844 comparison flagged differences in indicator presentation and controls. On hold pending LAKU-025 disposition.
- Revalidated after LAKU-025: 5950 DEVIATION for accessibility. Restored legend, warning, actions and all 20 source states: 5 marked empty, 8/16 marked answered, 13/19 unanswered, 20 current answered, all others including 2 answered (17/3). Tiles use at least 48 dp instead of 46, with extra empty/current symbols. Rei to inspect the visible cues on device.
- Priority: P1
- Depends on: LAKU-025
- References: UF-04, L4 · FigCraft: 5950
- Accept: Show review rows, answer indicators, return and submit controls using consistent choices.
- Verify: Compare selections with the question sample and inspect list end.

#### LAKU-027 — Render Quiz Result Variants

- Status: DONE
- Assignee: Rei
- Physical acceptance: Rei accepted this preview on POCO M7 Pro 5G on 2026-12-31, including minor visual and responsive differences. Physical TalkBack remains NOT VERIFIED.
- Evidence: 6072 and 6118: 390 x 844 comparisons completed; differences remain in illustration and score/summary styling. 34 targeted widget tests passed.
- Refinement: 6072 PASS. Shared medal and XP treatment, aligned score ring, summary and actions (85/100, 17/3, +100 XP). 6118 PASS. Repositioned native router and 60/100 ring, aligned 12/8 summary, advice and retry/study actions. Minor native glyph and router geometry differences. Widget and semantics checks found no explanation access or answer key on failure.
- Priority: P1
- Depends on: LAKU-004
- References: UF-04, L6 · FigCraft: 6072, 6118
- Accept: Share the result layout. Show completion and explanation access on pass. Show a below-80 score, study advice and retry on failure.
- Verify: Open both states and confirm failure has no explanation access.

#### LAKU-028 — Render Answer Explanation

- Status: DONE
- Assignee: Rei
- Physical acceptance: Rei accepted this preview on POCO M7 Pro 5G on 2026-12-31, including minor visual and responsive differences. Physical TalkBack remains NOT VERIFIED.
- Evidence: 6174: draft retained; 390 x 844 comparison flagged filter and action styling. Score and approved wrong/correct answers match the fixture. On hold pending LAKU-025 disposition.
- Revalidated after LAKU-025: 6174 PASS. Restored three wrapping filters, selected Semua, distinct wrong/right labels and icons, explanation panel, text material action and bottom controls. 85/100, question 2, 8.8.8.8 wrong and 192.168.1.10 correct. Text wrapping and baselines vary slightly.
- Priority: P1
- Depends on: LAKU-025
- References: UF-04, L4 · FigCraft: 6174
- Accept: Show prompt, user choice, correct answer, reasoning and material access in a standalone preview.
- Verify: Check option cues beyond color and long explanation wrapping.

#### LAKU-029 — Render Competency Completion

- Status: DONE
- Assignee: Rei
- Physical acceptance: Rei accepted this preview on POCO M7 Pro 5G on 2026-12-31, including minor visual and responsive differences. Physical TalkBack remains NOT VERIFIED.
- Evidence: 6553: 390 x 844 comparison showed action positions about 9 dp higher and differences in XP styling. Three targeted widget tests passed.
- Refinement: 6553 PASS. Shared medal, mint +150 XP total, checklist and progress spacing restored. Both controls now 1 dp higher. One static competency, 30% (3/10), no state changes.
- Priority: P1
- Depends on: LAKU-004
- References: UF-04, L6 · FigCraft: 6553
- Accept: Show one completed competency, its activity list and continue or return controls. No mentor approval or progress mutation.
- Verify: Check completed items against the source and verify no automatic unlock.

B05 AG17 initial checkpoint: LAKU-026 and LAKU-028 drafts were created and registered before the required LAKU-025 visual comparison. Both drafts were held while the initial visual findings were open. All seven B05 entries opened independently and returned via simulated Android Back.

Initial technical checkpoint: analyzer clean, 390 tests passed (exit 0), normal and preview debug APK builds and POCO preview installation succeeded. Activity launch reported OK; foreground was unconfirmed.

2026-12-31: LAKU-025 recovery above superseded the initial holds before revalidation of LAKU-026 and LAKU-028 under Rei's B05-only AG17 exception. No task is accepted by this exception.

**Updated B05 evidence (2026-12-31, uncommitted on `feat/quiz-completion-ui` at `863f43b`)**

- Compared fresh Flutter captures against all seven FigCraft frames at 390 x 844, inspected 360 x 844 and checked 320 x 568 at 2x on host. Local captures: `Documents/ArtCraft/Agents/FigCraft/B05-refined-v2/`. System bars represented by insets. The two 3867 labels flagged by the initial sampler contained full #475B52 pixels against #F6FBF7 (6.95:1).
- Format and `flutter analyze --no-pub` passed. `flutter test --no-pub`: 634 passed, exit 0. Includes 224 combinations of seven frames, widths 320/360/390/412/599/600/839/840 and scales 1/1.3/1.5/2, short heights at 320 and 600, text bounds, final actions, inert controls, semantics, Tab, minimum targets and contrast. No integration_test suite present.
- Gallery: seven categories, 26 unique entries, seven independent B05 opens and simulated Back returns. Normal startup and APK isolation verified. Debug builds exited 0: `lib/main.dart` 165457135 bytes, `lib/main_preview.dart` 165676078 bytes. Preserved as `Laku-B05-refined-normal.apk` and `Laku-B05-refined-preview.apk` in `%LOCALAPPDATA%/Temp/opencode/B05-refined-7c8d2390/`.
- POCO M7 Pro 5G, Android 16/API 36, about 384 x 853 dp: replacement install succeeded, installed APK hash matched preview. Cold launch OK (exit 0), MainActivity resumed and focused. Laku UI hierarchy showed Kuis and all six quiz entries. Physical acceptance and TalkBack NOT VERIFIED. Rei to check all seven previews including 6553 in Pembelajaran, Back, scrolling, large text, non-color cues, inert controls, pass-only explanation, native illustrations and single completion. M06 remains open.

**B05 acceptance, publication and integration (2026-12-31)**

- Rei accepted all seven B05 previews on POCO M7 Pro 5G: independent gallery access, Android Back, scrolling, reachable final controls, enlarged text, inert controls and native illustrations. No observed crash, clipping or overflow. Only the passed result shows the explanation action. Minor visual and responsive differences, including the 5950 accessibility deviation, were accepted. Physical TalkBack remains NOT VERIFIED.
- Final format verification: 17 files, zero changes. `flutter analyze --no-pub`: no findings. `flutter test --no-pub`: 634 passed, exit 0, including all 224 responsive combinations. The accepted application source was unchanged; existing normal and preview debug build evidence was reused without rebuilding or reinstalling. No `integration_test` suite exists.
- LAKU-025 was completed before finalizing LAKU-026 and LAKU-028. The original AG17 sequence was not compliant; the recovery is recorded above. The B05-only exception expired when M06 closed.
- Application commit [`39dc80df7c672ddee45d44efc27bac0f44a50be7`](https://github.com/aqilareindra/Laku/commit/39dc80df7c672ddee45d44efc27bac0f44a50be7) was pushed normally and verified on `origin/feat/quiz-completion-ui`. Parent and remote `develop`: `863f43b62fde91c9b947c4a6d27a694b14b71cf5`. Diff: 17 application and test files, +2253/-24.
- Stage B: [PR #15](https://github.com/aqilareindra/Laku/pull/15) merged into `develop` as `c178d55881eaba7e9d3e0bf74bfff80a1d6dc817`. The merge tree `8b7fbcc806906c3fcba9445c282363db9abfb57a` matches the accepted implementation commit `39dc80d`. [Documentation Guard](https://github.com/aqilareindra/Laku/actions/runs/52920748991) passed. Local `develop` was fast-forwarded; existing analyzer, test and debug APK evidence remains applicable.

### M07 — Roadmap Completion & Project UI

**Exit criteria** — Both project states remain available. Completion alone grants no certificate.

#### LAKU-030 — Render Roadmap Completion

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-017
- References: UF-05, K4 · FigCraft: 7560
- Accept: Show all required competencies complete and the project action available. Keep exam and certification conditional. Reuse matching map elements.
- Verify: Focused test passed (34), including copy/status, inert actions, semantics and all 32 width/scale combinations. Full suite passed (705 passed, 0 failed, 0 skipped), analyzer clean, and host render captured at `C:\Users\Reindra\AppData\Local\Temp\opencode\B06-render\7560.png`. Compared against FigCraft frame 7560: standalone app bar, completion/progress, project CTA, conditional exam/certificate cards and final roadmap action are present. Rei's grouped physical acceptance on POCO M7 Pro 5G passed: scrolling, Android Back, inert actions, no crash/clipping/overflow. TalkBack remains NOT VERIFIED. Application commit: `45c38b21d823cf48c5cccf71895b70aaccd4ed1b`; [PR #16](https://github.com/aqilareindra/Laku/pull/16) merged into `develop` as `9b11779`.

#### LAKU-031 — Render Available Project Challenge

- Status: DONE
- Assignee: Rei
- Priority: P1
- Depends on: LAKU-013
- References: UF-05, L6 · FigCraft: 8814
- Accept: Reuse Project Home with a checkmark and Mulai Proyek. Preserve the locked preview separately.
- Verify: Focused tests passed (36), including locked 8522 regression, available 8814 semantics and inert CTA, and 32 width/scale combinations. Host renders: `C:\Users\Reindra\AppData\Local\Temp\opencode\B06-render\8522.png` and `C:\Users\Reindra\AppData\Local\Temp\opencode\B06-render\8814.png`. Rei explicitly accepted the `Mulai Proyek` CTA below `Tersedia`, the resulting taller hero, and the existing `Icons.router` fallback. The implementation and FigCraft source are unchanged.
- Physical acceptance: Rei confirmed PASS for 8814 and the 8522 regression on POCO M7 Pro 5G, including scrolling, Android Back and inert actions. No crash, clipping or overflow observed. Physical TalkBack: NOT VERIFIED.
- Technical evidence: Full `flutter test --no-pub`: 705 passed, 0 failed, 0 skipped; focused B06 regression: 211 passed, 0 failed; analyzer clean. Both debug APK builds succeeded; the preview APK was installed and launched. Registry: 8 categories, 28 unique entries including the theme sample, and 27 unique numeric frame IDs. The normal entry point does not expose the gallery even in debug.
- Application commit: `45c38b21d823cf48c5cccf71895b70aaccd4ed1b`; [PR #16](https://github.com/aqilareindra/Laku/pull/16) merged into `develop` as `9b11779`. M07 is integrated; B07 remains unauthorized.

### M08 — Final Exam UI

**Exit criteria** — Five exam previews show no answer explanation or live countdown.

#### LAKU-032 — Render Final Exam Introduction

- Status: DONE
- Priority: P1
- Depends on: LAKU-024
- References: UF-06, L6 · FigCraft: 6607
- Accept: Show preparation, conditions and start action exactly as designed. Share matching introduction components.
- Verify: Compare exam-specific content and confirm no live eligibility checks.
- B07 evidence (2026-12-31, `feat/final-exam-ui`, uncommitted): Flutter 3.47.7, format and analyze PASS. `exam_previews_test.dart`: 9 widths (320, 360, 384, 390, 412, 599, 600, 839, 840) × scales 1/1.3/1.5/2, including 568 dp height and 24 dp system insets. PASS: 48 dp targets, contrast ≥4.5:1, completion labels/check marks, disabled unchecked agreement before/after tap, inert start and no eligibility logic.
- Visual PASS: inspected Figtree Flutter render against FigCraft 6607 at 390 × 844. Removed two extra prerequisites, centered metrics and aligned the completion count and footer. Native router details and system chrome differ slightly. Physical TalkBack NOT VERIFIED.
- Rei accepted the original 6607 preview on POCO M7 Pro 5G as part of the five-preview B07 review. Original preview APK evidence is under LAKU-035.
- Approved UF-06 correction: added static “Proyek disetujui • Email terverifikasi” below the three competency items and before Ketentuan, with natural wrapping and no live eligibility logic. Revised Flutter render at 390 × 844 inspected against FigCraft 6607: intentional prerequisite addition; retained illustration, metrics, unchecked agreement and disabled start. No FigCraft edits.
- Post-correction checks PASS: format, analyzer, git diff --check, targeted introduction at 320 × 568, 384 × 853 and 390 × 844 (scales 1/1.3/1.5/2), 46 examination tests, 756/756 full suite, and preview APK build. Both prerequisites verified reachable by scrolling; existing agreement and start remained inert. APK SHA-256 `bdb44f8aefe3ba57752f17a15e4d84385f28b5ae062afef04fb5045448483a04`.
- Updated preview APK installed on POCO M7 Pro 5G (`2409FPCC4G`) as an update with `adb install -r`; installed SHA-256 matched local `bdb44f8aefe3ba57752f17a15e4d84385f28b5ae062afef04fb5045448483a04`. No uninstall or app data deletion. Rei confirmed physical acceptance of corrected 6607, with project approval and verified email displayed. Intentional FigCraft deviation approved for UF-06. Physical TalkBack remains NOT VERIFIED.

#### LAKU-033 — Render Final Exam Question

- Status: DONE
- Priority: P1
- Depends on: LAKU-025
- References: UF-06, L4 · FigCraft: 6677
- Accept: Reuse matching question elements. Show remaining time, number, progress, choices, exit and review controls.
- Verify: Ensure the static timer remains visible with large text and control 6691 is inert.
- B07 checkpoint (2026-12-31): format, analyze and 370 targeted tests including exam, registry, gallery Back, entry isolation and quiz PASS. After header alignment, 23 exam/capture/registry checks and analyze PASS. Same 36 combinations as LAKU-032; 42:18 visible during scrolling and unchanged after one simulated minute, 24/40, 60%, exact prompt, four unchecked radio choices, disabled 6691 and actions, semantics, 48 dp targets and contrast ≥4.5:1 PASS.
- Visual PASS: inspected Flutter versus FigCraft 6677 at 390 × 844. Aligned timer with number above scrolling content, restored 4 dp choice gaps and tonal list action; all four choices and footer visible. Minor font/icon rasterization and system chrome differences. No blocking findings. Physical TalkBack NOT VERIFIED.
- Final render rechecked after darkening unchecked radio icons to onSurfaceVariant (outline on white was 4.32:1). Rei accepted the original 6677 preview on POCO M7 Pro 5G as part of the five-preview B07 review. Original preview APK evidence is under LAKU-035.

#### LAKU-034 — Render Final Exam Review

- Status: DONE
- Priority: P1
- Depends on: LAKU-026, LAKU-033
- References: UF-06, L4 · FigCraft: 6730
- Accept: Display final selections, indicators, return and submit using matching review elements.
- Verify: Compare with the exam question sample and check the final row.
- B07 evidence (2026-12-31): compared all 40 children of FigCraft grid 6773. Empty 9/19/27/39; flagged 9/12/24/33/38; 40 active and answered. 36 answered, 4 empty, 5 flagged. This 06:42 snapshot marks 24 answered without specifying a choice; 6677 remains unselected at 42:18.
- Format, analyze and 268 exam/capture, registry and quiz preview tests PASS. Same 36 combinations as LAKU-032: all 40 semantic labels and sizes, final row reachability, static timer, inert actions, contrast ≥4.5:1. Visual DEVIATION at 390 × 844: inspected Flutter against 6730; shared quiz grid uses 48 dp tiles instead of 46 dp fills and explicit empty/active symbols on 9/40 for non-color identification. Minor summary spacing differences. Physical TalkBack NOT VERIFIED.
- Rei accepted the original 6730 preview on POCO M7 Pro 5G, including the 48 dp indicators and explicit symbols on tiles 9 and 40. Original preview APK evidence is under LAKU-035.

#### LAKU-035 — Render Final Exam Result Variants

- Status: DONE
- Priority: P1
- Depends on: LAKU-027
- References: UF-06, L6 · FigCraft: 6936, 6997
- Accept: Show certificate confirmation on pass and score, threshold 80, competency advice and retry on failure. No issuance or new destination.
- Verify: Inspect both results. Neither offers answer explanations.
- B07 evidence (2026-12-31): inspected both Figtree Flutter renders against FigCraft at 390 × 844. 6936 PASS: 90/100, 36 correct, 4 wrong, competencies 10/9/8/9 out of 10, +500 XP and certificate confirmation static. 6997 PASS: 70/100, 28 correct, 12 wrong or empty, 8/6/7/7, three review priorities and retry. Threshold 80, no explanations or keys. Minor icon and line-wrap differences. FigCraft layer 7001 still says “ulangi kuis”; Rei approved changing only the Flutter description to “ulangi ujian” as an intentional deviation. The “Ulangi ujian” button (7047, UF-06) remains unchanged and inert. No FigCraft source edits.
- Final B07 checks: `dart format` clean (16 Dart files), `flutter analyze` clean, 51 exam checks including five captures, `flutter test` 756/756 PASS. 180 simulated screen/width/scale combinations including short viewports and insets; no observed overflow. Text and status icon contrast ≥4.5:1, 48 dp targets, semantics, inert actions, quiz regressions, independent gallery opening and simulated Back, normal entry isolation PASS. Nine categories, 32 unique numeric previews plus theme sample.
- Both debug builds PASS. Normal APK excluded preview entry and gallery. Verified `lib/main_preview.dart` entry, exam screens, package `id.laku.laku` and APK signature. Only preview installed via `adb install -r` on POCO M7 Pro 5G (Android 16, 1080 × 2400, 450 dpi); installed SHA-256 `b328328d34a9c7c99d3106659d097fb34b6dc83467a4d479aa1177d88e857cef` matches local build. No uninstall or data clear. Rei accepted all five original B07 previews on that device, including 6936 and 6997 before the copy correction. Physical TalkBack NOT VERIFIED. App and documentation uncommitted.
- After the 6997 correction: format and analyze PASS, 46 exam tests PASS (including both result variants), full suite 756/756 PASS. Updated 6997 capture at 390 × 844 shows the corrected description and unchanged retry button, with no observed layout regression. Preview build, package `id.laku.laku` and APK v2 signature verified; local SHA-256 `7c710fe7384dbca83e6a8d16d85ad55e225829e3a78398ccb220f87de9433c40`. Initial ADB checks found no device; the POCO M7 Pro 5G later became available (Android 16, 1080 × 2400, 450 dpi). Streamed `adb install -r` failed without a package-manager reason; `adb push` followed by `pm install -r` succeeded without uninstalling or clearing data. Installed APK SHA-256 matches the local build. Rei confirmed final physical acceptance of corrected 6997 on POCO M7 Pro 5G and accepted the intentional copy correction, native illustration differences, and the 6730 accessibility deviations. Physical TalkBack remains NOT VERIFIED.

### M09 — Visual Review & UI Verification

**Exit criteria** — All 40 tasks pass. Resolve Critical and Major findings, fix or obtain approval for Minor deviations and obtain Rei’s internal demo acceptance.

#### LAKU-036 — Audit Screen Coverage & Previews

- Status: TODO
- Priority: P1
- Depends on: LAKU-007, LAKU-008, LAKU-010, LAKU-011, LAKU-012, LAKU-014, LAKU-015, LAKU-018, LAKU-019, LAKU-022, LAKU-023, LAKU-028, LAKU-029, LAKU-030, LAKU-031, LAKU-032, LAKU-034, LAKU-035
- References: AG14, AG21–AG29
- Accept: Reconcile all 32 unique frame IDs with registry entries and actual widgets. Exclude helpers and optional views from counts.
- Verify: Start in Plan. Check all 30 screens and two panels for missing, duplicate, broken, invented or screenshot-only implementations.

#### LAKU-037 — Review Visual Fidelity

- Status: TODO
- Priority: P1
- Depends on: LAKU-036
- References: QA11, AG21–AG29
- Accept: Compare every preview with its source and approved overrides. Inspect hierarchy, copy, tokens, geometry, assets and states.
- Verify: Report AG28 visual status, frame ID, evidence and impact. Critical = broken or missing primary content. Major = substantial mismatch. Minor = small local deviation. Recheck fixes.

#### LAKU-038 — Verify Responsive Layout & Accessibility

- Status: TODO
- Priority: P1
- Depends on: LAKU-036
- References: QA12–QA14, L1–L7
- Accept: Check overflow, contrast, non-color cues, target sizes, keyboard, scrolling and insets across representative layouts.
- Verify: Use risk-based widget tests at 320/360/390/412/600/840 dp and text scales 1/1.3/1.5/2. Record coverage, omissions and reasons.

#### LAKU-039 — Verify Code Quality & Both Builds

- Status: TODO
- Priority: P1
- Depends on: LAKU-037, LAKU-038
- References: AG30–AG46, QA15
- Accept: Review reuse, imports, folder ownership, tokens and dependencies. Remove starter remnants within scope. Confirm no premature behavior or preview leakage.
- Verify: Run flutter analyze, flutter test, flutter build apk --debug and flutter build apk --debug -t lib/main_preview.dart. Save the normal APK before building the preview to avoid overwriting it.

#### LAKU-040 — Verify Physical Device & Demo Readiness

- Status: TODO
- Priority: P1
- Depends on: LAKU-039
- References: AG50–AG53, QA13
- Accept: Prepare Laku-UI-Preview.apk from the verified debug preview build. Launch it on POCO M7 Pro, inspect all categories and return from every preview.
- Verify: Record device evidence, scrolling, keyboard, system bars, crashes and overflow. Verify at least one other width. Keep pending until Rei accepts the internal demo.

## 6. Future Backlog

Planning only. After the internal demo, review lecturer feedback with Rei. Identify affected frames, obtain design and scope approval, synchronize specs, schedule approved changes and rerun affected checks. Review readiness and obtain explicit permission at each phase transition. Defer task IDs, estimates and detailed dependencies until planning begins.

### Phase 1B — Navigation & Interaction

| ID | Milestone | Scope |
|---|---|---|
| M10 | Routing & Main Navigation | go_router, named routes, five indexed branches, adaptive tabs, back behavior and scroll restoration. |
| M11 | Authentication Interaction | Login, registration, local validation, visibility, focus and recovery panels. |
| M12 | Interactive Roadmap & Learning Navigation | Pan, zoom, reset, focus, node panels, material and response navigation. |
| M13 | Assessment & Project Navigation | Choices, review, example outcomes, discussion, revisions and verified destinations. |

### Phase 1C — Local Simulation & Testing

| ID | Milestone | Scope |
|---|---|---|
| M14 | Local Data & Authentication Simulation | Riverpod, immutable models, fixtures, fake repositories, in-memory sessions and guards. |
| M15 | Learning Progress & Prerequisites | Unlock rules, material completion and synchronized Home and roadmap progress. |
| M16 | Quiz & Understanding Simulation | Answer validation, drafts, discussion, scoring, retries and completion. |
| M17 | Project & Final Exam Simulation | Mock approval, email eligibility, exam timer, scoring and completion scenarios. |
| M18 | Integration Testing & Demo Readiness | IT-01–IT-08, regression, errors, consistency, performance and device review. |

### Later phases

- Phase 2 — Backend Foundation. Validate candidates through proofs of concept before stack selection.
- Phase 3 — System Integration. Connect approved services through repository contracts.
- Phase 4 — Production Readiness. Review security, performance, testing and release preparation.

