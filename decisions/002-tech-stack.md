# Decision: Tech Stack for AI Image Compressor

**Date:** 2026-01-10  
**Status:** DECIDED  
**Deciding Factor:** Speed to deploy + zero backend costs

---

## Context

MVP is a static, client-side image compressor. No backend needed. Must:
- Deploy in <2 weeks
- Work offline after load
- Handle client-side image processing
- Be hostable for free/cheap

---

## Options Evaluated

| Option | Pros | Cons |
|--------|------|------|
| **Vanilla HTML/CSS/JS** | Simplest, no build step | Harder to maintain, no components |
| **React + Vite** | Popular, good tooling | Overkill for 1-page app |
| **Svelte + Vite** | Tiny bundle, reactive | Less common, smaller ecosystem |
| **Astro** | Static-first, islands | Complexity for single page |

## Hosting Options

| Option | Cost | Pros |
|--------|------|------|
| **Cloudflare Pages** | Free | Fast global CDN, generous limits |
| **Vercel** | Free tier | Easy deploy, good DX |
| **Netlify** | Free tier | Simple, proven |

---

## Decision

### Framework: **Vanilla HTML/CSS/JS + Vite**

**Reasoning:**
1. One-page app doesn't need React/Svelte overhead
2. Vite gives: HMR, bundling, modern JS, easy build
3. No framework lock-in
4. Smallest possible bundle = fastest load
5. AI can generate vanilla JS faster than framework code

### Image Processing: **browser-image-compression**

```
npm install browser-image-compression
```

**Reasoning:**
- 15KB gzipped, well-maintained
- Handles resize, compression, format conversion
- Client-side only (privacy aligned)
- WebP output supported

### Hosting: **Cloudflare Pages**

**Reasoning:**
- Free tier = 500 builds/month, unlimited bandwidth
- Global CDN = fast everywhere
- No cold starts (unlike Vercel functions)
- Easy custom domain

### Analytics: **Plausible Cloud**

- €9/month after free trial (or self-host later)
- Privacy-first = matches product positioning
- Simple: just the 4 metrics we need

---

## Final Stack

```
┌─────────────────────────────────────┐
│           FRONTEND                  │
│  HTML + CSS + Vanilla JS + Vite     │
├─────────────────────────────────────┤
│         IMAGE PROCESSING            │
│    browser-image-compression lib    │
├─────────────────────────────────────┤
│           HOSTING                   │
│       Cloudflare Pages (free)       │
├─────────────────────────────────────┤
│          ANALYTICS                  │
│      Plausible (privacy-first)      │
└─────────────────────────────────────┘
```

---

## Estimated Costs (Monthly)

| Item | Cost |
|------|------|
| Hosting | €0 |
| Domain | €1 (amortized) |
| Analytics | €9 |
| **Total** | **€10/month** |

Breakeven: 2 ad clicks or 2 Pro signups.

---

## Build Commands

```bash
# Init
npm create vite@latest imagecompress -- --template vanilla
cd imagecompress
npm install browser-image-compression

# Dev
npm run dev

# Build & Deploy
npm run build
npx wrangler pages deploy dist
```

---

## Why NOT More Complex

- No SSR needed (static content)
- No database (client-side only)
- No auth (MVP has no accounts)
- No API (future Pro tier)

Keep it simple. Add complexity only when revenue demands it.
