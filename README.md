# Speech Training App

Turn any sentence you want to master — interview answers, your elevator pitch, tricky phrases — into a personalized pronunciation coach.

The live application is branded "Cadence" in its UI; "Speech Training App" is this repository's project name.

This project started with a Proof of Concept (PoC) to validate pronunciation scoring and sample audio generation, and has since completed Phase 1 (fixed-template MVP) and Phase 2 (authentication and allowlist-gated access). The frontend is deployed on Vercel and the backend on AWS ECS/Fargate.

Live demo: https://speech-training-app-2f3r.vercel.app (access is allowlist-gated; see the landing page to request access)

---

## Overview

This application turns sentences you actually need to say — interview answers, career pitches, or any phrase you want to nail — into targeted pronunciation practice:

- Add your own practice sentences, not just pick from a fixed list
- Auto-generated native-speaker sample audio for every sentence you add (ElevenLabs)
- Word- and phoneme-level pronunciation scoring against your own sentences (Azure AI Speech)
- Preset categories also available for quick practice without any setup
- Score history and trend charts to track improvement over time

---

## Roadmap

This project is developed in phases:

- Phase 0: PoC — completed
- Phase 1: Fixed-template MVP — completed
- Phase 2: Authentication, allowlist-gated access, user-defined practice sentences, and AWS deployment — completed
- Phase 2.1: Backend CI/CD (GitHub Actions, OIDC, Trivy, PR checks, circuit breaker, Terraform) — completed
- Phase 3: Plan-based features, billing, multiple sample-audio voice options, and IT engineer vocabulary practice
- Phase 4: Interview FAQ and free-answer practice

For details:

- [Development Roadmap (EN)](docs/en/roadmap.md)
- [開発フェーズ定義 (JP)](docs/jp/開発フェーズ定義.md)
- [Phase 2 Current Status](docs/en/phase2-current-status.md)
- [Phase 2 Controlled Demo Requirements](docs/en/phase2-controlled-demo-requirements.md)

---

## PoC Specification

- [PoC Spec (EN)](docs/en/phase0-poc-spec.md)
- [PoC仕様書 (JP)](docs/jp/Phase0_PoC仕様書.md)

## Phase 1 MVP Specification

- [Phase 1 MVP Spec (EN)](docs/en/phase1-mvp-spec.md)
- [Phase 1 MVP Spec (JP)](docs/jp/phase1_MVP仕様書.md)
- [Phase 1 DB / Storage Design (EN)](docs/en/phase1-db-storage-design.md)
- [Phase 1 DB / ストレージ設計書 (JP)](docs/jp/phase1_DB_ストレージ設計書.md)

## Phase 2 Specification

- [Phase 2 DB / Storage Design (EN)](docs/en/phase2-db-storage-design.md)
- [Phase 2 DB / ストレージ設計書 (JP)](docs/jp/phase2_DB_ストレージ設計書.md)

## Infrastructure

- [Deployment Architecture (EN)](docs/en/deployment-architecture.md)
- [デプロイ構成 (JP)](docs/jp/デプロイ構成.md)
- [Deploy Runbook (EN)](infra/DEPLOY.md)

## Design and API

- [Frontend Architecture (EN)](docs/en/frontend-architecture.md)
- [フロントエンド設計 (JP)](docs/jp/フロントエンド設計.md)
- [Pronunciation Scoring API (EN)](docs/en/pronunciation-scoring-api.md)
- [発音スコアリング API (JP)](docs/jp/pronunciation-scoring-api.md)
- [Category / Sentence Deletion Behavior (EN)](docs/en/delete-behavior.md)
- [カテゴリ&定型文削除処理仕様 (JP)](docs/jp/カテゴリ&定型文削除処理仕様.md)

## Testing

- [Manual Testing Checklist (EN)](docs/en/phase2-manual-testing-checklist.md)
- [手動テストチェックリスト (JP)](docs/jp/Phase2_手動テストチェックリスト.md)

---

## Tech Stack

### Frontend

- React
- Next.js (App Router)
- TypeScript
- Tailwind CSS
- Recharts
- Vitest / React Testing Library

### Backend

- Java 21
- Spring Boot
- Spring Data JPA
- PostgreSQL

### Authentication

- Firebase Authentication (Google sign-in)
- Application-level allowlist, enforced on every protected API

### AI / Cloud Services

- Azure AI Speech / Pronunciation Assessment
- ElevenLabs Text-to-Speech
- Supabase PostgreSQL
- Supabase Storage

### Infrastructure

- Vercel (frontend, deployed from GitHub on push)
- AWS ECS/Fargate (backend container)
- Application Load Balancer with path-based routing
- CloudFront (TLS termination for the API)
- ECR, Secrets Manager, CloudWatch Logs
- Docker multi-stage builds

### CI/CD

- GitHub Actions: tests, Trivy scan, and image build on every pull request; ECR push and ECS deployment on merge to `main`
- OIDC federation to AWS — no long-lived access keys stored in GitHub
- Trivy image scanning (the build fails on fixable CRITICAL vulnerabilities)
- Branch ruleset on `main`: pull request and passing checks required, squash merge only
- Claude Code Review on pull requests (advisory)
- ECS deployment circuit breaker with automatic rollback
- Terraform for the pipeline's AWS resources
- Dependabot for GitHub Actions

---

## Current Status

### Phase 0 — Completed

The initial PoC verified the core pronunciation assessment flow.

Delivered scope:

- Transcript display
- Overall score display using Azure PronScore
- Sentence-level scores
- Word-level breakdown
- Phoneme-level breakdown
- First and second phoneme candidates with scores
- Raw Azure JSON viewer for development/debugging
- Sample voice playback with a custom audio player
- User-friendly error messages for basic API failures

### Phase 1 — Implementation Completed

Phase 1 turns the PoC into a minimally usable pronunciation training app.

Implemented scope:

- Fixed practice phrase categories loaded from the backend
- Fixed practice phrases loaded by category
- `display_text` used for UI display
- `scoring_text` used for Azure pronunciation assessment
- Browser recording converted to WAV and submitted for scoring
- Pronunciation assessment executed through `POST /api/pronunciation/score`
- Failed or invalid recognition results skipped from history persistence
- Assessment results saved to Supabase PostgreSQL
- Roger sample audio generated through `POST /api/sentence-templates/{templateId}/sample-audio`
- Generated sample audio stored in Supabase Storage and reused through public URLs
- Latest score for each sentence fetched through `GET /api/sentence-latest-scores`
- History trend data fetched through `GET /api/training-attempts/history-trends`
- Overall score trend chart implemented
- Daily last-5 average, 5-practice-day moving average, and 20-practice-day moving average displayed
- Score breakdown trend chart implemented for overall, accuracy, fluency, completeness, and prosody
- Practice and History screens connected through shared navigation
- Frontend configuration such as `API_BASE_URL` centralized under `frontend/src/lib/config.ts`
- Backend project directory flattened to `backend/`

### Phase 2 — Authentication, Allowlist-Gated Access, and User-defined Practice Sentences — Completed

This phase introduced Firebase / Google authentication, an application-level allowlist, user-defined categories, user-defined sentence templates, favorites, and a landing page with a trial access request flow.

The goal was not to launch the app as a public SaaS. The goal was to make it safe enough to use as a controlled portfolio demo for recruiters. That goal has been met.

Implemented scope:

- Firebase / Google authentication
- Application-level allowlist (`app_allowed_users`), enforced globally on all protected backend APIs via `FirebaseAuthenticationInterceptor`
- 401 for unauthenticated requests, 403 for authenticated-but-not-allowed requests (not on the allowlist, inactive, expired, or Firebase UID mismatch)
- User-defined categories and practice sentences, scoped to the owner's Firebase UID
- Seed categories and sentences are shared, ownerless system content, and are therefore read-only: they can be practiced but not edited or deleted, and a category lists the seed sentences plus the caller's own, never another user's
- Favorite templates
- Frontend API client that attaches Firebase ID tokens to every backend request
- Clear unauthorized / forbidden UI states, showing the backend's own denial message
- Landing page with a trial access request form
- Account menu (signed-in email + logout) in the app header

Deployment scope, completed after the application work above:

- Frontend and backend containerized and deployed to AWS ECS/Fargate, behind a single Application Load Balancer routing `/api/*` to the backend and everything else to the frontend, so production was same-origin. The frontend has since moved to Vercel — see "After Phase 2" below
- CloudFront in front of the load balancer for HTTPS, which Firebase Authentication requires
- All seven runtime secrets injected from Secrets Manager; `FirebaseConfig` accepts the service account as a JSON string with a fallback to Application Default Credentials for local development
- Allowed CORS origins moved from a hardcoded value to `CORS_ALLOWED_ORIGINS`
- Practice history keyed on a `user_id` derived server-side from the authenticated Firebase UID, replacing a browser-generated id that was accepted from the client — this closed an authorization gap and made history follow the user across devices

Remaining before broader use:

- Multiple sample-audio voice options (implemented at the database/design level; not yet exposed via API or UI — deferred to Phase 3)
- ~~Image tagging by commit hash instead of `latest`~~ — done in Phase 2.1
- ~~Automated backend deployment pipeline~~ — done in Phase 2.1

### After Phase 2 — Release stabilization

- `CODING_GUIDELINES.md`, derived from the patterns the codebase already follows, so AI-assisted changes stay consistent with existing code
- A single `useAuthStore` (Zustand) replacing three separate `onAuthStateChanged` subscriptions — a deliberate, narrowly scoped exception to the project's hook-local state convention
- Route guards on `/pronunciation` and `/history`, with an `isAuthInitialized` flag so an already-signed-in visitor isn't briefly redirected on load
- Frontend moved from a second Fargate task to Vercel, cutting roughly a third of the monthly cost and reducing frontend deployment to a git push. CloudFront remains, now fronting only the API

### Phase 2.1 — Backend CI/CD — completed

Replaced the manual backend runbook with a pull-request-based pipeline.

**Development flow**

1. Work on a branch and open a pull request
2. `backend-check` runs tests, builds the image, and scans it with Trivy; Claude Code Review comments on the change
3. Squash-merge to `main` (required: pull request and a passing `backend-check`; direct pushes are rejected)
4. `backend-deploy.yml` runs the tests again, builds and scans the image (tagged with the commit SHA), pushes it to ECR, and deploys a new task definition revision to ECS

**Safety nets**

- OIDC federation to AWS — no long-lived access keys in GitHub
- Trivy before push — a vulnerable image is never pushed or deployed
- `main` ruleset — admins can bypass only through a pull request, never by pushing directly
- ECS deployment circuit breaker — a revision that fails to start is rolled back automatically, and the pipeline run fails
- Terraform for the pipeline's AWS resources (ECR repository, OIDC provider, IAM role and policy) in `infra/terraform/`
- Dependabot keeps the GitHub Actions used by the workflows up to date

**Problems found along the way**

- Trivy failed the build twice: first on the Spring Boot version that had been running (fixed by upgrading to 4.0.9), then on Tomcat and HttpClient5 CVEs that Spring Boot had not picked up yet (fixed by overriding `tomcat.version`, `httpclient5.version`, and `httpcore5.version` in `pom.xml` until it does)
- The task definition had two sources of truth (the file in the repository and the revision in ECS); the stale `:latest` image in the file would have rolled the service back if registered by hand. The pipeline now renders the repository file, which is the only source
- The context-load test passed locally only because the Mac had the API keys set as environment variables; it failed in CI. The test profile now supplies dummy values
- A deliberately broken revision (missing `AZURE_SPEECH_KEY`) was rolled back by the circuit breaker after about 22 minutes, and the pipeline reported the failure

**Decisions**

- No approval gate on deployment: with one developer and one environment, an approval step only repeats the merge decision. The merge gate is the required `backend-check`
- Dependabot covers GitHub Actions only. Application dependencies (Maven, npm) are not auto-updated while test coverage is thin; Trivy still checks them on every build

For details:

- [Phase 2 Current Status](docs/en/phase2-current-status.md)
- [Phase 2 Controlled Demo Requirements](docs/en/phase2-controlled-demo-requirements.md)
- [Deployment Architecture](docs/en/deployment-architecture.md)

---

## Future Plans

### Phase 3 — Plan-based Features, Billing, Multiple Sample-Audio Voices, and IT Engineer Vocabulary Practice

Phase 3 introduces monetization and plan-based feature control.

Planned scope:

- Multiple sample-audio voice options (already implemented at the database/design level; exposing via API and UI is deferred to this phase)
- Free / Basic / Plus / Pro plan design
- Billing system integration
- Subscription status management
- Plan-based feature access
- Daily scoring limits by plan
- User-defined sentence features as upper-plan value
- User-defined sample audio generation as upper-plan value
- User-defined sentence scoring and history as upper-plan value
- IT engineer vocabulary practice
- Fixed-template practice and vocabulary practice as trial or lower-plan features
- Transparent plan boundaries and pricing

### Phase 4 — Interview FAQ and Free-answer Practice

Phase 4 expands the app beyond fixed sentence practice.

Planned scope:

- Interview FAQ practice
- Question prompts
- Question audio
- User answer text
- Sample audio generation for user answers
- Pronunciation scoring for user answers
- History for interview-answer practice
- Later free speaking mode

---

## Author

Takeshi Suzuki
