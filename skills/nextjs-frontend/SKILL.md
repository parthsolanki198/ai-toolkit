---
name: nextjs-frontend
description: Build and review Next.js (App Router) and React code — Server vs Client Components, data fetching, caching, forms, state, loading/error states, accessibility and bundle size. Use for Next.js/React features, refactors or reviews.
---

# Next.js / React

Check the project's Next.js and React versions first; caching defaults and APIs change between majors. Verify against current docs before relying on a specific API.

## Component boundaries

- Default to **Server Components**. Add `"use client"` only for interactivity (state, effects, event handlers, browser APIs).
- Push `"use client"` to the leaves: a client button inside a server page, not a client page.
- Never import server-only code (DB clients, secrets) into client components; mark such modules with `import "server-only"`.
- Props crossing server → client must be serializable; pass data, not functions or class instances.

## Data fetching

- Fetch on the server, in the component that needs the data; dedupe with the framework's request memoization rather than prop-drilling.
- Avoid client-side fetch-in-useEffect for data available at render time.
- Run independent fetches in parallel (`Promise.all`); avoid request waterfalls.
- Be explicit about caching/revalidation per route or fetch (static, time-based revalidate, or dynamic). After mutations, revalidate the affected paths/tags.

## Mutations and forms

- Server Actions or route handlers; validate every input on the server (e.g. a schema validator) even if the client validates too.
- Re-check authorization inside each action — actions are public endpoints.
- Show pending state, field errors and success feedback; handle double submit.

## State

Prefer, in order: server state from the URL/route → URL search params → local component state → lifted state → context → global store. Add a global store only with a concrete reason.

## UX states

- Every async route segment has `loading` and `error` handling; empty states are designed, not blank.
- Use `notFound()` for missing resources.

## Performance

- Watch client bundle size: heavy libraries stay on the server or are lazy-loaded (`next/dynamic`).
- `next/image` with explicit sizes; `next/font`; avoid layout shift.
- Avoid hydration mismatches: no `Date.now()`, `Math.random()` or `window` reads during render of client components without guarding.

## Accessibility

Semantic HTML first; labelled form controls; keyboard reachable and visible focus; colour contrast; `alt` text; ARIA only when no native element fits.

## Review checklist

- [ ] No unnecessary `"use client"`
- [ ] No client fetching of server-available data; no duplicate fetches
- [ ] Caching/revalidation intentional and documented
- [ ] Server-side validation + authz in every mutation
- [ ] Loading, error and empty states present
- [ ] No secrets or server-only modules reachable from client code
