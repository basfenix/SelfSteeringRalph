# Decision 001: Product Choice

**Date:** 2026-01-10  
**Status:** DECIDED  
**Decision:** AI Image Compressor

---

## Summary

After evaluating 8 product candidates through a 5-phase decision framework (Generate → Filter → Score → Validate → Decide), the loop has selected **AI Image Compressor** as the product to build.

---

## The Product

**Name:** TBD (e.g., "PixelShrink", "CompressLocal", "SnapTight")

**One-liner:** A privacy-first, browser-based image compression tool with modern format support.

**Core Value Proposition:**
- Images never leave your browser (client-side processing)
- Modern formats: WebP, AVIF conversion
- Fast, intuitive batch processing

---

## Why This Product

### Scored Highest (39/50)

| Criterion | Score | Reasoning |
|-----------|-------|-----------|
| Time to Revenue (3x) | 4 | Tool works on day 1, freemium converts fast |
| Build Complexity (2x) | 5 | Client-side, no backend for MVP |
| Defensibility (2x) | 2 | Commodity, but UX/SEO can be moat |
| SEO Potential (2x) | 5 | High-volume evergreen keywords |
| Revenue Ceiling (1x) | 3 | Low-ticket but API can scale |

### Beat the Alternative

Runner-up Legal Doc Generator (37pts) was rejected because:
- Harder SEO (Termly has years of backlinks)
- Higher trust barrier (users need to trust legal documents)
- Narrower differentiation angle (EU-only)

### Fits the Goal

The northstar is **€1k/month revenue**. Image Compressor wins because:
1. **Fastest to validate** — MVP in 2 weeks, measure within a month
2. **Lowest trust requirement** — Utility tool, no credibility needed
3. **Proven revenue model** — TinyPNG's $39/year shows willingness to pay
4. **SEO opportunity** — "Compress image" keywords = high volume, reachable

---

## Revenue Model

### Path to €1k/month

| Stream | Price | Volume Needed |
|--------|-------|---------------|
| Display ads (CPM €2) | ~€200/mo | 100k page views |
| Pro tier (API, no limits) | €5/mo | 160 subscribers |
| One-time license | €19 | 42 purchases |

**Target:** 50k monthly visitors → 0.5% convert → 250 paying users → €1,250/month

### Monetization Timeline

1. **Month 1-2:** Free with ads only (validate traffic)
2. **Month 3:** Add pro tier (validate payment willingness)
3. **Month 4+:** API access, CLI tool for developers

---

## Differentiation Strategy

We won't beat TinyPNG on brand. We beat them on:

1. **Privacy-first** — "Your images never leave your browser" (client-side processing)
2. **Modern formats** — WebP/AVIF support (most competitors lag)
3. **Developer-friendly** — API, CLI, bulk processing
4. **UX polish** — Drag-drop, instant preview, one-click download-all
5. **No limits** — Free tier generous, pro tier removes friction

---

## MVP Scope

**Must Have (Week 1-2):**
- [ ] Drag-drop image upload
- [ ] Client-side compression (canvas API or library)
- [ ] Quality slider with preview
- [ ] Download compressed image(s)
- [ ] WebP output option

**Nice to Have (Week 3-4):**
- [ ] AVIF support
- [ ] Batch processing
- [ ] Before/after comparison
- [ ] Size reduction stats

**Post-MVP:**
- [ ] Pro tier with API
- [ ] CLI tool
- [ ] WordPress plugin
- [ ] Browser extension

---

## Risks & Mitigations

| Risk | Severity | Mitigation |
|------|----------|------------|
| Commodity product | High | Brand, UX, SEO moat, move fast |
| Google Squoosh improves | Medium | Target different audience (non-technical) |
| SEO competition | Medium | Long-tail keywords, content strategy |
| Low willingness to pay | Medium | Start with ads, validate before pro tier |

---

## Success Metrics

| Metric | Target (Month 3) | Target (Month 6) |
|--------|------------------|------------------|
| Monthly visitors | 10k | 50k |
| Revenue | €100 | €500 |
| Pro subscribers | 10 | 100 |

---

## Next Steps

1. **Define MVP scope** → `specs/mvp.md`
2. **Choose tech stack** → `decisions/002-tech-stack.md`
3. **Identify acquisition channel** → SEO keyword research
4. **Build MVP** → Start only when loop is "ready"

---

## Decision Record

- **Alternatives Considered:** 8 candidates (see `research/product-candidates.md`)
- **Eliminated in Filtering:** 3 (see `research/phase2-filtering.md`)
- **Scored:** 5 (see `research/phase3-scoring.md`)
- **Validated:** 2 (see `research/phase4-validation.md`)
- **Selected:** AI Image Compressor (this document)
