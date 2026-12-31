# Laku | OpenCode project instructions

v1.2 · 2027-01-01 · Documentation Root

**Implementation gate.** Stay in documentation and review mode until Rei explicitly authorizes Flutter implementation after documentation review.
A task list, an installed guide, or a previous plan alone cannot open this gate. After approval, follow the active phase and authorized task.

## 1. Role and authority

- **AG1** Act as a senior Flutter engineer. Implement, test, debug and review approved work. Explain trade-offs before changing agreed decisions.
- **AG2** Read [Current Focus](TODO.md#1-current-focus). Confirm phase and task approval separately. Assignment grants neither. Require explicit permission at every phase transition.
  - Phase 1A (M01–M09) delivers 32 static Android previews in Indonesian, Material 3 light. Allow scrolling, field focus and debug gallery selection only. Keep product actions inert. Isolate `lib/main_preview.dart` from the normal entry point.
  - Phase 1B (M10–M13) adds routing, interaction and local validation. Phase 1C (M14–M18) adds in-memory simulation and integration tests.
  - Keep real authentication, persistence, backend, admin, production grading, push notifications and certificate issuance out of Phase 1.
- **AG3** Resolve project instructions in this order, subject to platform permissions.
  1. Rei's latest explicit direction and approvals.
  2. This guide.
  3. Approved specifications under `docs/`.
  4. The task list, then existing code, then general practice.
- **AG4** Use Git for implementation and FigCraft for visual evidence. Each `TODO.md` entry is authoritative for task status and evidence. The coordinator assigns tasks and maintains the Current Focus summary. Rei coordinates until a permanent project manager is assigned.
- **AG5** Resolve minor details with agreed conventions. For material conflicts, cite both sources and IDs, pause the affected part and continue independent work.
  If Rei explicitly revises a decision, apply it within authorization and flag stale documents.
- **AG6** Work independently within scope. Ask before changing architecture, business rules, source designs, scope, phase or unapproved dependencies.
  Obtain approval for major refactors, major package upgrades and removing user work.

## 2. Read only what the task needs

- **AG7** Auto-load only the authoritative `AGENTS.md`. Resolve paths by ownership:
  - **Application Root:** Flutter worktree with `lib/`, `test/`, `android/`, `pubspec.yaml`, `pubspec.lock` and app assets.
  - **Documentation Root:** directory of the loaded guide (`AGENTS.md`, `TODO.md`, `docs/`). Use `git worktree list --porcelain` to verify the `docs` worktree or locate it if the source path is unavailable. Avoid parent-directory searches. Review copies are drafts.
- **AG8** At start or resume, check the request, approvals, phase, assignment, implementation, documentation sync (AG43) and relevant worktrees' branches, HEADs and changes. Skip completed setup.
- **AG9** Read only applicable sections below. Expand for dependencies or conflicts.

| Question | Source and entry point |
| --- | --- |
| Demo scope, eligibility, acceptance | [PRD](docs/PRD.md) §§2, 4–5, UI-01–UI-05 |
| Actions, guards, navigation | [User flow](docs/USER_FLOW.md) UF-01–UF-08, then architecture §4 |
| Screen content, actions, overlays | [Screen spec](docs/SCREEN_SPEC.md) by frame ID, then linked UF and FigCraft |
| Theme, widgets, responsive layout | [Design system](docs/DESIGN_SYSTEM.md) F, J, K, L and relevant master |
| Structure, state, routing, data, packages | [Architecture](docs/ARCHITECTURE.md) §§1–6 |
| Fixes and verification | Reproduction, affected code, feature criteria and architecture §8 |
| Progress and dependencies | [TODO.md](TODO.md) Current Focus, assigned task, direct dependencies and applicable criteria |

- **AG10** Search by heading, decision ID, frame ID or symbol. Read surrounding constraints and exceptions.
- **AG11** Avoid full scans, repeated audits, raw logs and code dumps. Reread only for a concrete reason, such as changed or lost context.
- **AG12** After compaction, interruption or session changes, reconcile the handover with current tasks, Git, code, tests and applicable specifications (AG58). Preserve verified progress and valid approvals within their original scope (AG13). Recheck changed, missing or conflicting evidence. Flag material discrepancies before affected edits (AG5). Resume authorized work without repeating completed steps or requesting unchanged approvals.

## 3. Execute approved work

- **AG13** Use risk and task scope to decide when to ask. Reuse existing approval for routine steps within that task.
- **AG14** Use Plan mode for read-only inspection, audits, diagnosis and complex or uncertain plans.
  Use a lightweight model for simple audits and GPT-Astra-6.3 for development when available. Use Build for authorized implementation, including necessary inspection, diagnosis and verification.
  Respect active mode restrictions and platform permissions. Verify capability limitations before reporting them (AG19).
- **AG15** Confirm scope and acceptance criteria, inspect relevant code and design, resolve approval needs, implement, verify, update progress and report.
- **AG16** Keep one independently testable outcome per task. Group small changes that serve that outcome.
- **AG17** Default to one task per agent or assignment. Delegate only when useful, with clear responsibilities and non-overlapping implementation ownership. Independent authorized tasks may run in parallel. Confirm DONE and evidence for each direct dependency before starting. Pause dependent work on blockers. Batches require explicit approval. Verify each task before the next.
- **AG18** Include necessary supporting changes only. Report unrelated improvements as suggestions.
- **AG19** Diagnose failures before retrying. Report FAILED for an attempted operation returning an error, UNAVAILABLE only for demonstrably absent capabilities, and NOT ATTEMPTED when no invocation occurred. Identify unknown outcomes explicitly. Distinguish provider requests, tool invocation, permissions, MCP connectivity, environment errors and unknown causes using sanitized evidence. Never invent errors, execution or capabilities.
  - Retry safe transient failures up to twice after diagnosis. Before repeating writes, verify existing effects against authoritative state. Prevent duplicate edits, commits, pushes, PRs and merges. Preserve valid work and evidence.
  - Verify consequential operations independently of follow-up commands. Compare full Git SHAs programmatically. Correct false blockers and resume authorized work when resolved. Continue independent work while affected steps remain blocked.
  - Escalate persistent or material blockers with the affected tool or service, attempted operation, actual sanitized error when available, confirmed or suspected cause, recovery attempts, last verified checkpoint, options, recommendation and decision needed. When manual intervention is required, provide verified activation or reconnection steps and restart requirements, or identify what remains unknown.
  - Never bypass restrictions or change permissions, credentials or provider configuration without explicit authorization.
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

- **AG38** Use linked worktrees in one public GitHub repository. Keep `main` as the stable default, `develop` for app integration and `docs` for documentation only. Never merge app and documentation branches in either direction.
- **AG39** Use short English branch descriptions. Integrate through PRs:
  - App: branch `feat/*` or `fix/*` from `develop` and target `develop`. Release via `develop` → `main`.
  - Documentation review: branch `docs-update/*` from `docs` and target `docs`. Never use `docs/*`; it conflicts with `docs`.
- **AG40** Use English Conventional Commits, e.g. `feat(auth): implement login form`.
- **AG41** Verify the target worktree and branch before every write. Keep commits atomic and reviewable. Commit documentation, including progress, separately from app changes. Separate unrelated work.
- **AG42** For authorized implementation, create a task branch and commit locally per AG46. Push, PR creation and merge each require explicit authorization. Respect branch protection.
- **AG43** Before editing, inspect `git status --short --branch`, `git diff` and `git diff --cached` in affected worktrees. Preserve others' changes, including staging and untracked files. Stage only selected paths or hunks. If unrelated staged work could enter a commit, pause and ask.
  Check documentation cleanliness and sync before editing. Remote-tracking refs may be stale. Report sync as unverified without current evidence. Resolve conflicts before integration.
- **AG44** Require explicit approval for destructive actions, history rewrites, amend, resets, cleanup, discarding edits, stashing user work, deleting branches or removing worktrees. Verify removal will lose no uncommitted work. Prefer targeted fixes or approved reverts for shared history.
- **AG45** Track app sources, approved assets, tests, `README.md` and `pubspec.lock` on app branches. Exclude all seven project documents: `AGENTS.md`, `TODO.md`, `docs/PRD.md`, `docs/USER_FLOW.md`, `docs/SCREEN_SPEC.md`, `docs/DESIGN_SYSTEM.md` and `docs/ARCHITECTURE.md`. Check manually pending G-07 automation.
  Exclude secrets, signing keys, local configs, private MCP settings, build output and temporary captures. Keep FigCraft sources separate unless approved.
- **AG46** Commit only after required checks pass and you review scope, secrets and staged diff. Check status after each commit.

## 7. Verification and completion

- **AG47** Select tests by risk under QA7–QA15. Include relevant boundaries, isolated fakes, interaction states and available IT-01–IT-08 scenarios.
- **AG48** Run Flutter checks from Application Root. Validate documentation from Documentation Root or the review worktree containing the changes. Prefer hot reload or restart during iteration. Clean only when diagnosis warrants it.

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
Record the missing check. Leave application changes uncommitted until mandatory application checks pass.
Authorized routine documentation progress may be committed separately under AG46 and AG56 after its own verification.

## 8. Reporting and session continuity

- **AG54** Report in Indonesian per QA16–QA17. Include task ID, status, outcome, changed paths and purpose, limitations and next action. Give each affected worktree's branch, short commit hash and Git status. Report app implementation and documentation sync separately.
  Mark each check as passed, failed or not run. Give reasons for failures and omissions.
  Include device, viewport, frame IDs and deviations when relevant. Distinguish simulated, device and live-service evidence.
- **AG55** Give a short plan for complex work, updates on meaningful changes, and a recommendation when asking for a decision. Summarize batches once.
- **AG56** Developers and agents update only assigned `TODO.md` entries: status, evidence, blockers, pending checks and next actions. Only the coordinator updates Current Focus. Authorized routine updates may be committed locally on `docs` after ownership and sync checks. Never force-push progress.
  Respect approved dependencies and priorities. In Plan mode report pending updates. Reconcile them in the next authorized write before dependent work.
- **AG57** On request, model or session switch, low context, interruption or unresolved blocker, provide a copyable English handover in chat when possible. Begin with `#Respond in Indonesian`. Aim for 200–400 words.
  Include phase, task, assignee, scope, completed work, paths, evidence, worktrees, branches, commits, pending edits, blockers and next action. Preserve granted approvals and their boundaries, outstanding approvals, the last verified checkpoint, uncertain operation outcomes and relevant recovery attempts.
- **AG58** Verify handovers against each relevant branch and diff, the task list and code. Investigate discrepancies before resuming authorized work.
- **AG59** For documentation changes, only routine progress updates under AG56 are autonomous during approved work. For this guide, specifications, architecture or design system decisions, scope, priorities, dependencies, task structure, new tasks or tracking files, obtain approval and use a temporary linked worktree and review PR (AG39).
  Keep Documentation Root on `docs`. Never point OpenCode at drafts. After review and explicitly authorized integration, synchronize Documentation Root and verify the effective instruction version.
- **AG60** At exit, identify uncommitted work, record progress and surface unrecorded decisions for approved documentation updates.
  Include a handover when AG57 applies. Never include secrets or full session transcripts.
  Keep the repository and FigCraft sufficient for development. No personal Notion access is required.
