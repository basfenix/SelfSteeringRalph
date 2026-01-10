# Phase 4: Candidate Validation

Date: 2026-01-10

## Validation Methodology

For each candidate, answer:
1. **Can we differentiate?** — What angle makes us not-just-another-clone?
2. **Is the revenue path clear?** — How do we get to €1k/month?
3. **What are the risks?** — What could kill this product?

---

## Candidate 1: AI Image Compressor

### Competition Analysis

| Competitor | Strengths | Weaknesses |
|------------|-----------|------------|
| **TinyPNG** | Brand recognition, WordPress plugin, simple UX | 5MB limit free, no control over compression, $39/year pro |
| **Squoosh** (Google) | Open-source, advanced controls, side-by-side preview | No batch processing, complex for beginners |
| **Compressor.io** | Multiple formats, lossy/lossless options | Limited batch, generic UX |
| **Optimizilla** | 20 images at once, quality slider | Outdated UI, no modern formats (AVIF) |
| **Online Image Tool** | Unlimited files, no size cap | No WebP/AVIF, basic features |

### Differentiation Opportunities

1. **Privacy-first positioning**: "Your images never leave your browser" — client-side only
2. **Modern format focus**: WebP + AVIF conversion (competitors lag here)
3. **Developer-friendly**: API access, CLI tool, bulk processing
4. **UX innovation**: Drag-drop batch + instant preview + one-click download-all
5. **Smart compression**: AI-assisted quality selection (optimal balance per image)

### Revenue Path to €1k/month

| Revenue Stream | Price | Conversions Needed |
|----------------|-------|-------------------|
| **Pro tier** (API access, no limits) | €5/month | 200 users |
| **One-time license** | €19 | 53 purchases |
| **Display ads** (CPM ~€2) | ~€200/month | 100k page views |

**Realistic path**: 50k monthly visitors → 0.5% convert to pro → 250 paying users → €1,250/month

### Risks

| Risk | Severity | Mitigation |
|------|----------|------------|
| Commodity product | High | Brand, UX, SEO moat |
| Google Squoosh improves | Medium | Move faster, different audience |
| SEO competition | Medium | Long-tail keywords, content strategy |

### Validation Verdict: ✅ VIABLE

- Differentiation possible via privacy + modern formats
- Revenue path clear (ads + freemium)
- Fast to build (2-3 weeks MVP)
- High-volume SEO keywords available

---

## Candidate 2: Legal Doc Generator

### Competition Analysis

| Competitor | Strengths | Weaknesses |
|------------|-----------|------------|
| **Termly** | Full compliance suite, cookie consent, multiple policies | Complex pricing, enterprise focus |
| **PrivacyPolicies.com** | Simple generator, multiple policy types | Generic output, no jurisdiction focus |
| **GDPRPrivacyNotice.com** | Free, GDPR-focused | Very basic, no customization |
| **GetTerms.io** | Developer-focused | Limited to terms/privacy |

### Differentiation Opportunities

1. **EU/GDPR specialization**: Deep focus on European compliance
2. **Jurisdiction-specific**: Country-specific templates (Germany, France, Netherlands)
3. **Plain language**: No legalese, human-readable policies
4. **Industry templates**: SaaS, e-commerce, freelancer-specific policies
5. **Auto-update**: When laws change, policies update automatically

### Revenue Path to €1k/month

| Revenue Stream | Price | Conversions Needed |
|----------------|-------|-------------------|
| **One-time policy** | €29 | 35 purchases |
| **Bundle (3 policies)** | €59 | 17 purchases |
| **Subscription** (auto-updates) | €9/month | 112 subscribers |

**Realistic path**: Harder. SEO competition is strong. Termly dominates "privacy policy generator."

### Risks

| Risk | Severity | Mitigation |
|------|----------|------------|
| **Termly/established competitors** | High | Niche down to specific country |
| **Legal liability** | Medium | Clear disclaimers, not legal advice |
| **Trust barrier** | Medium | Need credibility signals |
| **SEO difficulty** | High | Incumbents have years of backlinks |

### Validation Verdict: ⚠️ RISKIER

- Differentiation possible but narrow (EU-only angle)
- Revenue path exists but SEO is harder
- Trust/credibility harder to establish
- More content/marketing required

---

## Head-to-Head Comparison

| Factor | Image Compressor | Legal Doc Generator |
|--------|------------------|---------------------|
| **Build time** | 2-3 weeks | 3-4 weeks |
| **SEO difficulty** | Medium (high volume, manageable competition) | Hard (entrenched competitors) |
| **Differentiation** | Strong (privacy, modern formats) | Narrow (EU specialization) |
| **Trust required** | Low (utility tool) | High (legal documents) |
| **Revenue clarity** | High (ads + freemium proven) | Medium (needs subscription model) |
| **Risk level** | Medium | High |

---

## Recommendation

**Winner: AI Image Compressor**

Reasons:
1. **Faster to validate** — Can launch MVP in 2 weeks and measure
2. **Lower trust barrier** — Users don't need to trust you with legal matters
3. **Clearer SEO path** — High-volume keywords, less entrenched competition
4. **Proven revenue models** — TinyPNG's $39/year shows willingness to pay
5. **Technical moat possible** — WebP/AVIF + client-side processing = differentiator

**Legal Doc Generator remains backup** if Image Compressor fails to gain traction.

---

## Next Step

→ **Phase 5**: Document final decision in `decisions/001-product-choice.md`
