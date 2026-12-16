# PulseRelay
Reliable webhook delivery for small SaaS teams: send an event once, and PulseRelay signs it, delivers it and retries until it lands.

## Why
When a receiving server is down or slow, webhooks get lost, and nobody notices until a customer complains. Building retries, signing and delivery logs yourself takes weeks. PulseRelay absorbs those hiccups and shows your team exactly what failed and why.

## Status
🚧 Day 1, building in public. Follow along on LinkedIn.

## Roadmap
- [ ] Stage 1: receive, sign and deliver events, with a dashboard of every attempt
- [ ] Stage 2: never lose an event (queues and automatic retries)
- [ ] Stage 3: fair and secure for every customer (rate limits and tenant isolation)

## Stack
TypeScript · Node.js · PostgreSQL