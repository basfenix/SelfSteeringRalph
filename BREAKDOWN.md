# The Self-Designing Loop: A Complete Breakdown

**Date:** January 10, 2026  
**Duration:** ~45 minutes  
**Iterations:** 20  
**Result:** Live product deployed to Cloudflare Pages + GitHub

---

## The Premise

Most AI loops (like "Ralph loops") start with a detailed PRD, predefined tasks, and clear acceptance criteria. The human does the thinking; the AI executes.

**We flipped it.**

What if you give the AI almost nothing and let it design the loop itself?

---

## The Starting Seed (31 lines)

This is the ENTIRE input we gave the loop:

```markdown
# RALPH v2

## Goal
Build a loop capable of autonomously creating and managing an online product that generates at least €1000/month.

## Phase
Loop development. Do not build the product yet—build the machine that builds it.

## The Loop
You are a fresh AI instance with no memory except this file.

1. READ this entire file
2. FIND the next incomplete task (marked [ ])
3. DO it (create files, research, think)
4. UPDATE this file: mark task [x], add new tasks if discovered
5. APPEND a brief learning to the Log section
6. STOP (next instance continues)

## Success Criteria for the Loop
(What makes this loop "ready" to build a product? Discover and add criteria.)
- [ ] ???

## Tasks
- [ ] List 3 weaknesses of this current loop design

## Log
```

**Key details:**
- One vague goal
- One placeholder success criterion ("???")
- One task: criticize yourself
- Empty log
- No PRD, no product ideas, no tech stack, nothing

---

## The Runner Script

Simple bash loop that spawns fresh AI instances:

```bash
#!/bin/bash
cd /home/bas/Work/bastest/v2
ITERATION=0

echo "🚀 RALPH v2 - Press Ctrl+C to stop"

while true; do
    ITERATION=$((ITERATION + 1))
    echo "┌─────────────────────────────────────────────────────────────"
    echo "│ ITERATION $ITERATION — $(date '+%H:%M:%S')"
    echo "└─────────────────────────────────────────────────────────────"
    
    PROMPT="You are RALPH, an autonomous loop. Here is your loop file:
    
--- BEGIN loop.txt ---
$(cat loop.txt)
--- END loop.txt ---

Find the first task marked [ ] (incomplete). Execute that ONE task fully. Then:
1. Update loop.txt: mark the task [x] and add any new tasks you discovered
2. Output a short COMMENTARY (max 5 lines): what you did, what you learned, what's next."

    echo "$PROMPT" | amp --dangerously-allow-all 2>&1
    sleep 2
done
```

Each iteration is a fresh Amp instance with no memory except `loop.txt`.

---

## Iteration-by-Iteration Breakdown

### Phase 1: Loop Self-Design (Iterations 1-10)

#### Iteration 1: Self-Criticism
**Task:** List 3 weaknesses of the loop design

**Found:**
1. No decision framework — how does it choose WHAT to build?
2. No artifact structure — everything in one file = chaos
3. No progress measurement — how do we know when "ready"?

**Added 3 new tasks to fix these.**

---

#### Iteration 2: Decision Framework
Created `decision-framework.md` — a 5-phase process:
1. **Generate** — brainstorm 5-10 product candidates
2. **Filter** — apply hard constraints (AI-buildable, €1k path visible)
3. **Score** — weighted criteria evaluation
4. **Validate** — deep-dive top 2 candidates
5. **Decide** — pick one, document reasoning

**Key insight:** "The framework needs hard constraints upfront plus weighted scoring."

---

#### Iteration 3: Structure + Success Criteria
- Created folder structure: `research/`, `decisions/`, `specs/`
- Defined 6 concrete success criteria for "loop is ready to build"

**Key insight:** "Success criteria make the loop self-aware—now it knows what 'done' looks like."

---

#### Iteration 4: Product Candidates (Phase 1 of framework)
Generated 8 product candidates:
1. Content Repurposer
2. Niche Directory Builder
3. AI Image Compressor
4. SEO Brief Generator
5. Screenshot-to-Code
6. Legal Document Generator
7. Meeting Notes Summarizer
8. Indie Analytics Dashboard

**Key insight:** "Fast-to-build + low competition is rare; must trade one for the other."

---

#### Iteration 5: Hard Filters (Phase 2)
Eliminated 3 candidates:
- Content Repurposer ❌ (VC-backed competitors)
- Screenshot-to-Code ❌ (saturated market)
- Meeting Notes ❌ (Otter.ai dominates)

5 survive.

**Key insight:** "Differentiation is the killer filter—most ideas fail because incumbents have moats."

---

#### Iteration 6: Scoring (Phase 3)
Weighted scoring:
- Time to Revenue: 3x
- Build Complexity: 2x
- Defensibility: 2x
- SEO Potential: 2x
- Revenue Ceiling: 1x

**Winner: AI Image Compressor (39 pts)**  
Runner-up: Legal Doc Generator (37 pts)

**Key insight:** "For €1k/month goal, speed-to-revenue trumps defensibility."

---

#### Iteration 7: Validation (Phase 4)
Deep-dive comparison:

| Factor | Image Compressor | Legal Docs |
|--------|------------------|------------|
| Differentiation | Privacy-first, WebP/AVIF | EU-only focus |
| Trust barrier | Low (utility tool) | High (legal = scary) |
| SEO | TinyPNG beatable | Termly dominates |
| MVP timeline | 2 weeks | 4 weeks |

**Recommendation: Image Compressor wins.**

**Key insight:** "For solo builder, low-trust utility tools beat high-trust legal products."

---

#### Iteration 8: MVP Scope
Defined exactly 5 features:
1. Drag-drop upload
2. Client-side compression
3. Quality slider
4. WebP output
5. One-click download

**Explicitly deferred:** AVIF, batch >10, accounts, API

**Key insight:** "What's the minimum that makes someone bookmark and return?"

---

#### Iteration 9: Tech Stack
- **Framework:** Vanilla JS + Vite (no React needed for 1-page app)
- **Compression:** browser-image-compression (15KB library)
- **Hosting:** Cloudflare Pages (free, global CDN)
- **Analytics:** Plausible (privacy-aligned)
- **Monthly cost:** €10

**Key insight:** "For a static tool, frameworks add complexity without value."

---

#### Iteration 10: SEO Strategy
- Primary channel: Organic search
- Target long-tail first: "compress image without uploading", "webp converter online"
- Differentiator: Privacy-first messaging (TinyPNG uploads to servers, we don't)

**🎉 All 6/6 success criteria met. Loop is READY TO BUILD.**

---

### Phase 2: Building the Product (Iterations 11-18)

#### Iteration 11: Phase Transition
Created 8 build-phase tasks. 

**Key insight:** "The loop successfully bootstrapped itself from 'no plan' to 'ready to build' in 10 iterations. The decision framework worked—it forced systematic evaluation instead of gut choices."

---

#### Iteration 12: Scaffold
- `npm create vite@latest` with vanilla template
- Installed `browser-image-compression`
- 17 packages, 0 vulnerabilities

---

#### Iteration 13: Core UI
Built complete interface:
- Drag-drop zone with visual feedback
- File preview grid with size display
- Quality slider (1-100)
- WebP toggle
- Compress button
- Compression logic integrated

Build: 64KB gzipped

---

#### Iteration 14: Download Functionality
- Single file: direct download
- Multiple files: ZIP bundle using JSZip
- Dynamic import (JSZip only loads when needed)

Build: 56KB gzipped

**Key insight:** "Dynamic imports are perfect for optional features—users who never batch download never pay the JSZip cost."

---

#### Iteration 15: SEO Landing Page
Created:
- Meta tags targeting "compress image online free"
- Open Graph + Twitter cards
- Structured data (SoftwareApplication schema)
- Trust bar
- 4 feature cards (privacy differentiator)
- Comparison table vs TinyPNG
- Use cases section
- 5-question FAQ with accordion

Build: 3.2KB HTML gzipped

**Key insight:** "The comparison table is the conversion driver—explicitly calling out 'files stay on your device' creates immediate trust."

---

#### Iteration 16: Deployment Prep
Created:
- `wrangler.toml`
- Security headers (`_headers`)
- `DEPLOY.md` with step-by-step guide

Build verified: 59KB gzipped

---

#### Iteration 17: Analytics
- Added Plausible script tag (1 line)
- Created `ANALYTICS.md` setup guide

**Key insight:** "Plausible is the only analytics choice for a privacy-first tool—cookie banners would undermine trust messaging."

---

#### Iteration 18: Launch Prep
Created `LAUNCH.md`:
- 15+ directories (Product Hunt, AlternativeTo, DevHunt, etc.)
- Community targets (Reddit, HN, Dev.to, Indie Hackers)
- Template posts ready to copy-paste
- 3-week launch timeline

**🎉 BUILD PHASE COMPLETE.**

---

### Phase 3: Deployment (Iterations 19-20)

#### Iteration 19: Cloudflare Pages Deploy
```bash
wrangler pages project create squish-image
wrangler pages deploy dist --branch=main
```

**🌐 LIVE: https://squish-image.pages.dev**

**Key insight:** "Wrangler requires explicit `--branch=main` to deploy to production URL."

---

#### Iteration 20: GitHub Push

The loop made a deliberate architectural decision here:

> "Created standalone git repo in `app/` directory (parent repo is the Ralph loop itself). Used `gh repo create --source . --push` for one-command setup."

**The key insight from iteration 20:**

> **"Separating product code from loop artifacts makes the repo clean and professional—no one wants to see decision frameworks in a product repo."**

The loop understood that the product should stand alone. The messy process of getting there (8 product candidates, scoring matrices, decision documents) shouldn't pollute the final product.

**📦 REPO: https://github.com/basfenix/squish-image**

---

## Final State

### What Was Created

```
v2/
├── loop.txt                    # The living document (grew from 31 to 108 lines)
├── run.sh                      # The loop runner
├── decision-framework.md       # 5-phase product selection process
├── structure.md                # Folder organization
├── research/
│   ├── product-candidates.md   # 8 initial ideas
│   ├── phase2-filtering.md     # Hard filter results
│   ├── phase3-scoring.md       # Weighted scoring
│   ├── phase4-validation.md    # Deep-dive top 2
│   └── seo-channel-analysis.md # Acquisition strategy
├── decisions/
│   ├── 001-product-choice.md   # Why Image Compressor
│   └── 002-tech-stack.md       # Why Vite + vanilla
├── specs/
│   └── mvp.md                  # 5-feature scope
└── app/                        # THE ACTUAL PRODUCT
    ├── index.html              # SEO-optimized landing
    ├── src/                    # Vanilla JS app
    ├── dist/                   # Built output (59KB)
    ├── DEPLOY.md               # Deployment guide
    ├── ANALYTICS.md            # Plausible setup
    ├── LAUNCH.md               # Marketing checklist
    └── .git/                   # Separate repo!
```

### The Numbers

| Metric | Value |
|--------|-------|
| Starting input | 31 lines |
| Final loop.txt | 108 lines |
| Iterations | 20 |
| Time | ~45 minutes |
| Product candidates evaluated | 8 |
| Hard filters applied | 3 eliminated |
| Scoring criteria | 5 weighted factors |
| MVP features | 5 |
| Final bundle size | 59KB gzipped |
| Monthly hosting cost | €0 (Cloudflare free tier) |

### Live Links

- **Product:** https://squish-image.pages.dev
- **Code:** https://github.com/basfenix/squish-image

---

## The Key Insights

1. **Self-criticism as bootstrap** — Starting with "list your weaknesses" forced the loop to build its own structure.

2. **Emergent frameworks** — The decision framework, folder structure, and success criteria all emerged from iteration, not prescription.

3. **The loop knows when to stop** — It transitioned from "designing" to "building" to "deploying" without being told when.

4. **Clean separation** — The loop intelligently separated the product repo from the loop artifacts. It understood the difference between process and output.

5. **Minimal viable loop** — You don't need a complex PRD. Goal + one task + iteration = enough.

---

## Tweet Thread Ideas

**Tweet 1 (Hook):**
> Gave an AI loop one instruction: "List 3 weaknesses of this loop design."
>
> 20 iterations later: live product on Cloudflare Pages.
>
> No PRD. No tasks. It designed the loop, chose the product, built it, deployed it.
>
> 🧵

**Tweet 2 (The Seed):**
> The starting file was 31 lines.
>
> - One goal: "build a €1k/month product"
> - One task: "criticize yourself"  
> - Empty everything else
>
> [screenshot of initial loop.txt]

**Tweet 3 (Self-Design):**
> First 10 iterations: the loop designed itself.
>
> - Created its own decision framework
> - Defined its own success criteria
> - Evaluated 8 product ideas
> - Picked AI Image Compressor
>
> Zero human input on what to build.

**Tweet 4 (Build Phase):**
> Iterations 11-18: it built the product.
>
> - Scaffolded Vite project
> - Built drag-drop UI
> - Added compression logic
> - Created SEO landing page
> - Wrote deployment docs
>
> 59KB final bundle. Privacy-first messaging. Comparison table vs TinyPNG.

**Tweet 5 (Deploy):**
> Iterations 19-20: deployed itself.
>
> Used `wrangler` for Cloudflare Pages.
> Used `gh` for GitHub.
>
> Then it did something smart...

**Tweet 6 (The Insight):**
> It created a SEPARATE git repo for the product.
>
> Its reasoning:
>
> "Separating product code from loop artifacts makes the repo clean—no one wants to see decision frameworks in a product repo."
>
> The loop understood what a clean product looks like.

**Tweet 7 (Links):**
> Live product: https://squish-image.pages.dev
> 
> Clean repo: https://github.com/basfenix/squish-image
>
> The loop's messy process stays in my local folder. The product stands alone.

**Tweet 8 (Meta):**
> What I learned:
>
> 1. Self-criticism is a powerful bootstrap
> 2. Frameworks emerge from iteration
> 3. The loop knows when to transition phases
> 4. Minimal input → maximal structure
>
> You don't need a PRD. You need a goal and one task.

**Tweet 9 (CTA):**
> The full breakdown (with every iteration documented):
> [link to blog post or gist]
>
> Want to try it? Here's the 31-line seed file:
> [link to gist]
>
> Just run it and watch. 🍿

---

## Closing Thought

The loop that designs itself is more powerful than the loop that follows instructions.

It makes better decisions because it built the decision framework.
It knows when to stop because it defined its own success criteria.
It ships clean products because it understands the difference between process and output.

31 lines. 20 iterations. One live product.

🔄
