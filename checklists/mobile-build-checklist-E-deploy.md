# Track E — GitHub Pages Deployment

**Goal:** `main` is always published as rendered HTML, and no PR can
break that silently. `.github/workflows/deploy-pages.yml` builds the
PreTeXt targets on every push and every pull request, and publishes to
Pages on a push to `main` or a manual `workflow_dispatch` — never from a
pull request.

Branch previews were removed in August 2026. A PR labeled `preview` used
to deploy that branch, which — with one Pages site per repo — replaced
the live site until the PR merged. That was the price of reviewing from
a phone while travelling; with that need gone, the label and both of its
job gates were removed. PRs still build, and now build unconditionally:
under the old scheme an unlabelled PR ran no build at all.

## Task E1 — Align the deploy config with the repo (do this first)

1. Read `project.ptx`. The workflow runs `pretext build --deploys` then
   `pretext deploy --stage-only`, so what gets published is exactly what
   project.ptx marks for deployment — no workflow edit needed.
2. Verify the deploy configuration in `project.ptx` still covers every
   HTML target worth publishing and that a landing page ties them
   together. As of the August restructuring there are three, all
   carrying a `deploy-dir`:

   | Target     | deploy-dir | What it is                              |
   |------------|------------|-----------------------------------------|
   | `homepage` | `stu`      | Homepage + syllabus + notes, student     |
   | `key`      | `key`      | The same document, instructor key        |
   | `text`     | `book`     | Coursebook                               |

   There is **no** standalone notes target and none is needed — the
   guided notes are a chapter of `source/homepage.ptx`, so they ship
   inside `homepage` and `key`. Do not add one.
3. Confirm the one-time setting in the PR body as a reviewer to-do:
   Settings → Pages → Source = "GitHub Actions".
4. Trigger `workflow_dispatch` on the branch; the Actions run must go
   green end-to-end and the landing page must link every target.
   **This publishes.** Dispatch is not branch-restricted, so a dispatch
   run on a branch puts that branch on the live site until something
   re-deploys `main` — the one remaining way to do what `preview` used
   to do by accident. Prefer reading the PR build's `github-pages`
   artifact (E2 step 4); dispatch on a branch only when you mean to
   publish it.

**Acceptance:** dispatch run deploys; `https://<user>.github.io/<repo>/`
lists all targets with a correct ref/sha stamp.

## Task E2 — CI hygiene (standing rule)

1. Every PR is built automatically — there is nothing to opt into. Link
   the Actions run in the PR body and confirm it is green on the head
   commit, not on an earlier push.
2. That run is the authority on gate 3 (`pretext build`) whenever you
   could not build locally: it has TeX and Asymptote, and most
   environments do not. Say plainly in the PR which gates you ran
   yourself and which you are leaning on CI for.
3. After merge, confirm the `main` push re-deployed green. If the live
   site is stale for any reason, dispatch the workflow on `main`.
4. To read a PR's rendered HTML before merge — the thing previews used
   to give you — download the `github-pages` artifact from that PR's
   build run and open it locally. It is the exact tree that would have
   been published, but retention is short (about a day), so grab it
   while the run is fresh. Otherwise build locally, or review after
   merge on the live site.
