# testapp

## Stack
- Ruby on Rails + PostgreSQL (multi-database: primary, cache, queue, cable, rails_pulse)
- Inertia.js + Vite + TypeScript (no separate API — server renders props)
- Devise (auth) · Action Policy (authorization) · Alba (serializers)
- Solid Queue + Mission Control (background jobs)

## Workflow
1. Write a spec in `docs/specs/<feature>.md` for non-trivial features
2. Open a GitHub Issue referencing the spec; add it to the Project board
3. When coding, reference the issue number and spec file for full context

## Key conventions
- Style: Standard (Evil Martians) — never RuboCop defaults
- Serializers: Alba only — never JBuilder
- Authorization: Action Policy (policy objects) — never CanCan/Pundit
- Avoid N+1: Prosopite middleware is active in development
- Migrations: Strong Migrations blocks unsafe ops — check before running

## Dashboards (development)
- /rails_pulse   — app monitoring
- /pghero        — Postgres performance
- /letter_opener — email preview
    - /jobs          — job queue (Solid Queue)
