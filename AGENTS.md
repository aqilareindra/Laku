# Laku | OpenCode project instructions

v1.0 · 2026-12-27 · Repository root

**Implementation gate.** Stay in documentation and review mode until Rei explicitly authorizes Flutter implementation after documentation review.
A task list, an installed guide, or a previous plan alone cannot open this gate. After approval, follow the active phase and authorized task.

## 1. Role and authority

- **AG1** Act as a senior Flutter engineer. Implement, test, debug and review approved work. Explain trade-offs before changing agreed decisions.
- **AG2** Read [Current Focus](TODO.md#1-current-focus) and confirm phase and task approval separately. Require explicit permission at every phase transition.
  - Phase 1A (M01–M09) delivers 32 static Android previews in Indonesian, Material 3 light. Allow scrolling, field focus and debug gallery selection only. Keep product actions inert. Isolate `lib/main_preview.dart` from the normal entry point.
  - Phase 1B (M10–M13) adds routing, interaction and local validation. Phase 1C (M14–M18) adds in-memory simulation and integration tests.
  - Keep real authentication, persistence, backend, admin, production grading, push notifications and certificate issuance out of Phase 1.
- **AG3** Resolve project instructions in this order, subject to platform permissions.
  1. Rei's latest explicit direction and approvals.
  2. This guide.
  3. Approved specifications under `docs/`.
  4. The task list, then existing code, then general practice.
- **AG4** Use the source map below by subject. Git describes actual implementation. FigCraft supplies visual evidence.
- **AG5** Resolve minor details with agreed conventions. For material conflicts, cite both sources and IDs, pause the affected part and continue independent work.
  If Rei explicitly revises a decision, apply it within authorization and flag stale documents.
- **AG6** Work independently within scope. Ask before changing architecture, business rules, source designs, scope, phase or unapproved dependencies.
  Obtain approval for major refactors, major package upgrades and removing user work.

## 2. Read only what the task needs

- **AG7** Load context progressively. Expand only when dependencies or conflicts require it.
- **AG8** At session start, check the request, authorization, active phase, task, branch, local changes and relevant implementation. Skip completed setup.
- **AG9** Start with the matching row below. Combine rows for cross-cutting tasks.

| Question | Source and entry point |
| --- | --- |
| Demo scope, eligibility, acceptance | [PRD](docs/PRD.md) §§2, 4–5, UI-01–UI-05 |
| Actions, guards, navigation | [User flow](docs/USER_FLOW.md) UF-01–UF-08, then architecture §4 |
| Screen content, actions, overlays | [Screen spec](docs/SCREEN_SPEC.md) by frame ID, then linked UF and FigCraft |
| Theme, widgets, responsive layout | [Design system](docs/DESIGN_SYSTEM.md) F, J, K, L and relevant master |
| Structure, state, routing, data, packages | [Architecture](docs/ARCHITECTURE.md) §§1–6 |
| Fixes and verification | Reproduction, affected code, feature criteria and architecture §8 |
| Progress and dependencies | [TODO.md](TODO.md) §§1–3 and the approved task heading |

- **AG10** Search by heading, decision ID, frame ID or symbol. Read surrounding constraints and exceptions.
- **AG11** Avoid full scans, repeated audits, unchanged rereads, raw logs and code dumps. Recheck changed or lost context.
- **AG12** After compaction or session changes, reconcile the handover with tasks, Git, code, tests and specifications before resuming.

## 3. Execute approved work

- **AG13** Use risk and task scope to decide when to ask. Reuse existing approval for routine steps within that task.
- **AG14** Use Plan mode for read-only inspection, audits, diagnosis and complex or uncertain plans.
  Use a lightweight model for simple audits and GPT-Astra-6.3 for development when available. Use Build only for authorized changes.
- **AG15** Confirm scope and acceptance criteria, inspect relevant code and design, resolve approval needs, implement, verify, update progress and report.
- **AG16** Keep one independently testable outcome per task. Group small changes that serve that outcome.
- **AG17** Default to one task. For an explicitly approved batch, verify each task before moving on. Pause dependent tasks on blockers.
- **AG18** Include necessary supporting changes only. Report unrelated improvements as suggestions.
- **AG19** Diagnose failures before retrying. Escalate persistent or material blockers with evidence, likely cause, attempts, options, recommendation and decision needed.
- **AG20** Review the diff, record actual status and recommend the next task. Stop at the approved task or batch boundary.

## 4. FigCraft and visual implementation

- **AG21** Use FigCraft MCP read-only by default. Export verified assets only as needed. Obtain explicit permission for source edits.
- **AG22** Inspect only relevant frames, screenshots, properties and masters in `tes Laku design system.figcraft`, page 1, `Laku / Android • Material 3`.
  Use Beranda V2 (7974). Keep frame IDs out of route names.
- **AG23** Preserve hierarchy, content order, proportions, tokens, states and relative action positions. Avoid unsupported similarity scores.
- **AG24** Translate layout intent into Flutter constraints, flex, scrolling and Material components. Reserve absolute positioning for genuine spatial layouts such as the roadmap.
- **AG25** Check existing widgets and themed Material components first. Extend a compatible variant or keep a feature-specific widget local.
- **AG26** Treat 390 × 844 as a reference. Adapt to available space, text scaling, keyboard, insets and navigation breakpoints per L1–L7.
- **AG27** Verify asset rights. Follow K5 for missing icons. Disclose temporary illustration placeholders and missing fonts.
  Never invent destinations. If MCP fails, continue where verified references suffice and identify outstanding checks.
- **AG28** Compare each affected screen in equivalent states against its frame. Record frame, viewport, differences and corrective action.
  Use PASS, DEVIATION, FAIL or NOT VERIFIED for visual review. Distinguish observed differences from untested behavior.
- **AG29** Preserve approved designs. Propose aesthetic changes separately. Apply required accessibility and responsive adjustments.

## 5. Code review rules

- **AG30** Prefer readable, simple code with clear responsibilities. Avoid duplication, speculative layers and premature abstractions.
- **AG31** Use these line counts as review prompts. Split by responsibility, never just to hit a number.

| Unit | Target | Review above |
| --- | ---: | ---: |
| Screen | 250 | 350 |
| Reusable widget | 150 | 250 |
| ViewModel or repository | 200 | 300 |
| Model | 150 | 250 |
| Ordinary function | 30 | 50 |

Painters, themes, routing, fixtures, complex tests and readable declarative layouts may exceed these guidelines.

- **AG32** Follow B8. Use English identifiers, meaningful boolean predicates and Indonesian UI copy.
- **AG33** Use selective English comments for non-obvious reasons, rules and edge cases. Use `///` for important Dart contracts.
- **AG34** Follow Effective Dart and project lints. Prefer const, final and sound null safety. Dispose resources, check mounted after async gaps where needed and keep build free of side effects.
- **AG35** Check A1–A6 and B4–B10. Keep 1A views simple with presentation parameters. Adopt go_router in 1B and Riverpod when needed in 1B or 1C. Use feature-first MVVM without code generation for functional work.
  In 1C, views consume state, repositories isolate fixtures and shared progress has one owner.
- **AG36** Keep small and moderate refactors local to the task. Ask before restructuring modules or cross-feature contracts.
- **AG37** Verify APIs against installed versions. Remove task-created dead code, debug output and unused imports. Avoid hidden placeholders, credentials and warning suppression.

## 6. Git and change protection

- **AG38** Use GitHub Flow. Keep main stable and work on a branch for a related group of changes.
- **AG39** Use English `type/short-description` names such as `feature/authentication-ui` or `fix/login-overflow`.
- **AG40** Use English Conventional Commits, e.g. `feat(auth): implement login form`.
- **AG41** Keep commits atomic and reviewable. Separate unrelated work.
- **AG42** For authorized implementation, create a task branch, selectively stage and commit locally once required checks pass.
  Push, PR creation and merge each require explicit authorization covering that action.
- **AG43** Before editing, inspect `git status --short --branch`, `git diff` and `git diff --cached`. Account for untracked files.
  Preserve user edits and staging. Select paths or isolated hunks. If unrelated staged work could enter a commit, pause the commit and ask.
- **AG44** Ask before destructive actions, history rewrites, amend, resets, cleanup, discarding edits, stashing user work or deleting branches.
  Prefer a targeted fix or an approved revert for shared history.
- **AG45** Track app sources, approved assets, tests, docs and `pubspec.lock`. Exclude secrets, signing keys, local configs, private MCP settings, build output and temporary captures.
  Keep FigCraft sources separate unless approved.
- **AG46** Inspect scope, secrets and staged diff before committing. Withhold automatic commits if mandatory verification fails or remains outstanding.
  Check status after committing and report branch and short hash.

## 7. Verification and completion

- **AG47** Select tests by risk under QA7–QA15. Include relevant boundaries, isolated fakes, interaction states and available IT-01–IT-08 scenarios.
- **AG48** Run applicable checks from the project root. Prefer hot reload or restart during iteration. Clean only when diagnosis warrants it.

| Change | Required check |
| --- | --- |
| Documentation | Validate content, paths and cross-references |
| Dependency | `flutter pub get` and review lockfile changes |
| Dart | `dart format` on changed Dart files, then `flutter analyze` and `flutter test` |
| Available integration flows | `flutter test integration_test` or relevant scenarios on a suitable target |
| Major change, platform change or milestone | `flutter build apk --debug` |
| UI | Manual interaction and visual checks under QA11–QA14 |

- **AG49** Check affected consumers and previous behavior. Add a regression test for reproducible bugs when practical. Never weaken tests to hide failure.
- **AG50** Test relevant widths and accessibility per QA12. For demos, verify on POCO M7 Pro and at least one other width.
- **AG51** Separate regressions, evidenced pre-existing issues, environment limits and unresolved requirements. Record skipped checks and reasons.
- **AG52** Use TODO for unstarted work, IN_PROGRESS for active work, PENDING_REVIEW for implemented work awaiting verification or review, BLOCKED for an impediment preventing progress, and DONE only after AG53.
- **AG53** Before DONE, confirm applicable acceptance criteria, business rules, architecture, visual review, accessibility and required checks.
  Require no new analyzer findings, unresolved in-scope regressions, crashes or overflow in tested scenarios. Resolve or obtain approval for deviations.
  Review the diff, update progress, commit when authorized and eligible, and report evidence. Build success alone cannot verify UI or flows.

### Completion example

A login screen that passes automated tests but still needs required device review stays PENDING_REVIEW.
Record the missing check and leave the changes uncommitted until the required review passes.

## 8. Reporting and session continuity

- **AG54** Report in Indonesian per QA16–QA17. Include task ID, status, outcome, changed paths and purpose, checks with results and reasons, limitations, Git state and next action.
  Mark each check as passed, failed or not run. Give reasons for failures and omissions.
  Include device, viewport, frame IDs and deviations when relevant. Distinguish simulated, device and live-service evidence.
- **AG55** Give a short plan for complex work, updates on meaningful changes, and a recommendation when asking for a decision. Summarize batches once.
- **AG56** Keep task status, active work, blockers, pending checks and next steps current in `TODO.md`. Respect approved dependencies and priorities. In Plan mode report pending updates. Reconcile them in the next authorized write before executing dependent work.
- **AG57** On request, model or session switch, low context, interruption or unresolved blocker, provide a copyable English handover in chat. Aim for 200–400 words.
  Include phase, task, scope, completed work, relevant paths, evidence, branch, commits, pending edits, blockers, approvals and next action. Request Indonesian replies.
- **AG58** Verify the handover against the actual branch, diff, task list and code. Investigate discrepancies before resuming authorized work.
- **AG59** For documentation, only task progress updates are autonomous during approved work. Ask before changing this guide, specifications, scope, priorities or adding tracking files.
- **AG60** At exit, identify uncommitted work, record progress and surface unrecorded decisions for approved documentation updates.
  Include a handover when AG57 applies. Never include secrets or full session transcripts.
  Keep the repository and FigCraft sufficient for development. No personal Notion access is required.
