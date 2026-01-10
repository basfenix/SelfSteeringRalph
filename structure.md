# RALPH v2: Artifact Structure

## Design Principles
1. **loop.txt stays lean** — only tasks, status, and brief log
2. **Decisions are immutable** — once made, they're reference docs
3. **Research is disposable** — working notes that inform decisions
4. **Each folder has ONE purpose**

## Folder Structure

```
v2/
├── loop.txt              # The brain: tasks, state, log (keep <200 lines)
├── structure.md          # This file: how artifacts are organized
├── decision-framework.md # How to make decisions (process doc)
│
├── research/             # Working notes, explorations, data
│   ├── product-candidates.md
│   ├── competitor-analysis.md
│   └── market-data.md
│
├── decisions/            # Immutable: what we decided and why
│   ├── 001-product-choice.md
│   ├── 002-tech-stack.md
│   └── 003-mvp-scope.md
│
├── specs/                # What to build (after product chosen)
│   ├── mvp-spec.md
│   ├── user-flows.md
│   └── architecture.md
│
└── product/              # The actual product code (when ready)
    └── (created when loop enters build phase)
```

## File Naming
- Decisions: numbered prefix for chronology (`001-`, `002-`)
- Research: descriptive, can be deleted after decision made
- Specs: created only after product decision locked

## Rules
1. Never put research in loop.txt — reference the file instead
2. Decisions include: context, options considered, choice, reasoning
3. When loop.txt exceeds 200 lines, archive old log entries to `log-archive.md`

## Migration
- Current `decision-framework.md` stays at root (it's a process, not a decision)
- Future research goes in `research/`
- First decision will be `decisions/001-product-choice.md`
