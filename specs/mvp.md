# MVP Specification: AI Image Compressor

**Date:** 2026-01-10  
**Target Build Time:** 2 weeks  
**Goal:** Validate that users want this product before investing more

---

## MVP Philosophy

**Ship the smallest thing that proves demand.**

Not: "What features would be nice?"  
But: "What's the minimum that makes someone bookmark this and return?"

---

## Core Features (5 Maximum)

### Feature 1: Drag-and-Drop Upload
**What:** Drag images onto page OR click to select files  
**Why:** Zero friction entry point  
**Acceptance Criteria:**
- Supports JPG, PNG, GIF
- Accepts multiple files at once (up to 10)
- Shows file preview immediately
- Max file size: 10MB per image

### Feature 2: Client-Side Compression
**What:** Compress images entirely in browser (no server upload)  
**Why:** THE differentiator — privacy-first positioning  
**Acceptance Criteria:**
- Uses browser canvas API or browser-image-compression library
- No data ever leaves user's device
- Works offline after initial page load
- Compression completes in <3 seconds for typical image

### Feature 3: Quality Slider
**What:** User controls compression quality (1-100)  
**Why:** Gives control, teaches value of tool  
**Acceptance Criteria:**
- Default: 80% quality
- Live preview updates as slider moves
- Shows estimated file size at each quality level
- Shows compression ratio ("60% smaller")

### Feature 4: WebP Output Option
**What:** Convert to WebP format in addition to original format  
**Why:** Modern format support = differentiation from dated competitors  
**Acceptance Criteria:**
- Toggle: "Output as WebP"
- Default: OFF (output same format as input)
- Shows format badge on output preview

### Feature 5: One-Click Download
**What:** Download compressed image(s) instantly  
**Why:** Completes the value loop  
**Acceptance Criteria:**
- Single image: direct download
- Multiple images: download as ZIP
- Filename: `{original}-compressed.{ext}`
- Shows total size saved

---

## Explicitly NOT in MVP

| Feature | Why Deferred |
|---------|--------------|
| AVIF support | Browser support still inconsistent |
| Batch processing (>10) | Adds complexity, validate need first |
| Before/after slider comparison | Nice UX, but not core value |
| User accounts | Zero-friction first, accounts later |
| API access | Pro tier post-validation |
| File history | Requires storage, adds complexity |

---

## Technical Constraints

- **No backend required for MVP** — purely static site + client-side JS
- **Must work on:** Chrome, Firefox, Safari, Edge (last 2 versions)
- **Mobile:** Responsive but desktop-first
- **Performance:** Time-to-interactive <3s on 3G

---

## Success Criteria

MVP is validated when:
- [ ] 100+ users complete the compress→download flow (tracked)
- [ ] Return visitor rate >10%
- [ ] At least 1 unprompted testimonial/share

---

## User Flow

```
1. Land on page → see clear headline + drop zone
2. Drag image(s) → previews appear with original sizes
3. Adjust quality slider → see live preview + estimated size
4. (Optional) Toggle WebP output
5. Click "Compress" → processing happens client-side
6. Click "Download" → get compressed file(s)
7. See stats: "You saved 2.4MB (67%)"
```

---

## MVP Pages

| Page | Purpose |
|------|---------|
| `/` | Main tool — the entire MVP is one page |
| `/about` | Privacy promise, how it works (SEO) |

That's it. One functional page.

---

## Analytics (Minimal)

Track only what matters for validation:
1. Page views (basic traffic)
2. Compress button clicks (tool usage)
3. Download completions (full value delivery)
4. Return visits (stickiness)

Tool: Plausible or self-hosted (privacy-aligned).

---

## Next Steps

1. → `decisions/002-tech-stack.md` — What to build this with
2. → SEO keyword research — How users will find it
3. → Build — Only after loop is "ready"
