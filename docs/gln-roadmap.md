# Guided Lecture Notes (GLN) Roadmap — Track C

The plan for the MA 301 guided-notes worksheets: one PreTeXt `<worksheet>`
per class meeting under `source/notes/`, wired into the notes chapter
(`source/notes.ptx`). This roadmap is the authoritative work-list for
Track C; **each C2 PR flips its row's `status`**
(`todo` → `in-review` → `done`).

## How the notes are wired

- **Entry point / targets** (`project.ptx`): `homepage` (student HTML,
  output `output/stu`) and `key` (instructor HTML, output
  `output/key`), both built from **`source/homepage.ptx`** — a `<book>`
  that includes the frontmatter, the syllabus, and `source/notes.ptx`.
  A third target, `text`, builds the coursebook into `output/book`. All
  three carry a `deploy-dir`. There is no standalone notes target and no
  PDF target.
- **Structure:** `source/notes.ptx` is a single `<chapter>` titled
  *Guided Lecture Notes* that `<xi:include>`s every worksheet directly,
  in teaching order, as `./notes/<slug>.ptx`. The per-section
  `sec-*.ptx` container files described in earlier revisions of this
  roadmap were never created and are **not** part of the design; the
  "Container:" lines that used to head each section table have been
  removed. Adding a worksheet is: drop the file in
  `source/notes/`, add one `<xi:include>` to `source/notes.ptx`.
- **Authoring conventions:** `checklists/worksheet-conventions.md`
  (shared byte-identical with `diff-eqs-course`) for the student/
  instructor split, plus **CLAUDE.md §3a** for this repo's page format
  (titled `<assemblage>` boards, TikZ figures, no roman-numeral
  headers).
- **The two agree as of the mechanism-2 rewrite.** The shared file
  used to prescribe a *paired*
  `<exercise component="stu" workspace="Xin">` /
  `<exercise component="key">` carrying a `<solution>` — the shape no
  Section 1 worksheet used. It now prescribes what this repo actually
  does: one `<exercise>` whose `<statement>` holds the prompt, then a
  `<p component="stu" workspace="Xin"/>`, then a `<p component="key">`
  with the answer, and no `<solution>` anywhere, so visibility does not
  depend on the publication files' `<exercise-worksheet @solution>`.
  `geoff-cox/diff-eqs-course` moved all 15 of its worksheets onto the
  same mechanism in the paired PR, so the file stays byte-identical in
  both repos. Never change it in one repo alone.
- **Models:** worksheets 1–11 follow §3a; `ws-vectors` and
  `ws-dot-product` are the reference implementations. Only the three
  Section 3 worksheets (`ws-surface-integrals`, `ws-divergence-theorem`,
  `ws-stokes-theorem`) are still on the older layout — roman-numeral
  `<term>` headers, duplicated `<exercise component="stu">` /
  `<exercise component="key">` pairs, and `<solution>` elements — and
  are the remaining sweep. The four `ws-review-*` worksheets now live in
  `source/bookends/` (the review-topics appendix) rather than the notes
  chapter, and have not been swept. `<commentary>` is gone from the repo
  (Task **M6**, complete) and must not be reintroduced.

## Status legend

- `done` — drafted and wired into the notes build.
- `in-review` — a C2 PR is open for it.
- `todo` — not yet drafted.

Formatting is tracked **separately** from this status: worksheets 1–11
all follow the CLAUDE.md §3a page format and the
`component="stu"`/`component="key"` split (Task M6 is complete),
whatever their review status.

## Source scope

Topic authority is `docs/ma301-syllabus-2015.md`: **Vector Analysis**
(vector fields, line integrals, conservative fields, Green's Theorem,
parameterization of curves/surfaces, the Divergence Theorem, Stokes'
Theorem) plus **Miscellaneous** (Fourier series, complex variables,
partial differential equations). The old Beamer decks in
`source/notes/legacy/` follow that same arc, so the worksheet sequence
mirrors the decks, sourced additionally from the kept coursebook
chapters where they overlap. Foundational multivariable calculus
(functions of several variables, partial derivatives, multiple
integrals) sits in the coursebook as prerequisite support and has **no**
deck; per the instructor's decision, the GLN opens with a short
**Section 0** of *review* worksheets for the prerequisite topics MA 301
most directly builds on, sourced from the coursebook. These are lighter
refreshers, not full guided-notes meetings.

---

## Section 0 — Multivariable Calculus Review (Prerequisite)

Short *review* worksheets for the prerequisite multivariable topics that
MA 301's vector analysis most depends on — the geometry of functions of
several variables (graphs and level sets), partial derivatives, and
double/triple integration. No decks; sourced from the coursebook. (Multivariable chain
rule, extreme values, Lagrange multipliers, and change of variables are
intentionally **not** included as standalone reviews — they are less
central to vector analysis; see open questions if you want any added. A
limits/continuity review is **shelved** pending the instructor's decision
on an epsilon–delta treatment.)

| # | worksheet slug | title | old deck(s) | book section(s) | status |
|---|---|---|---|---|---|
| R1 | `ws-review-multivariable-functions` | Graphs and Level Sets (Review) | — (from coursebook) | `sec_multi_intro` | done |
| R2 | `ws-review-partial-derivatives` | Partial Derivatives (Review) | — (from coursebook) | `sec_partial_derivatives`, `sec_total_differential` | done |
| R3 | `ws-review-double-integrals` | Double Integrals (Review) | — (from coursebook) | `sec_iterated_integrals`, `sec_double_int_volume`, `sec_double_int_polar` | done |
| R4 | `ws-review-triple-integrals` | Triple Integrals in Cylindrical & Spherical Coordinates (Review) | — (from coursebook) | `sec_triple_int`, `sec_cylindrical_spherical` | done |

## Section 1 — Functions, Vectors, and Vector Fields

| # | worksheet slug | title | old deck(s) | book section(s) | status |
|---|---|---|---|---|---|
| 1 | `ws-function-notation` | Review of Multivariable Function Notation | `00_01_Intro`, `1-0-notes-intro` | `sec_multi_intro`, `sec_vvf` | done |
| 2 | `ws-vectors` | Vectors | `01_01_Vectors`, `1-1-notes-vectors` | `sec_space_coord`, `sec_vector_intro` | done |
| 3 | `ws-dot-product` | The Dot Product | `01_02_Dot_Product` | `sec_dot_product` | done |
| 4 | `ws-cross-product` | The Cross Product | `01_03_Cross_Product` | `sec_cross_product` | done |
| 5 | `ws-curves` | Curves and Vector-Valued Functions | `01_04_Curves` | `sec_vvf`, `sec_vvf_calc`, `sec_tan_norm`, `sec_curvature` | in-review |
| 6 | `ws-gradient` | The Gradient and Directional Derivatives | `01_05_Gradient` | `sec_partial_derivatives`, `sec_directional_derivative` | in-review |
| 7 | `ws-vector-fields` | Vector Fields | *(from coursebook; deck material in `01_05_Gradient`)* | `sec_vector_fields` | in-review |

Rows 1–4 are `done`; rows 5–7 are still `in-review`. All seven follow
the CLAUDE.md §3a page format (titled `<assemblage>` boards, single
`<exercise>`s whose `component="stu"` workspace paragraph and
`component="key"` answer paragraph carry the split, TikZ figures) and
completed Task M6 — no `<commentary>` blocks remain, so the
reading-check answers reach the instructor copy.

## Section 2 — Line Integrals and Green's Theorem

| # | worksheet slug | title | old deck(s) | book section(s) | status |
|---|---|---|---|---|---|
| 8 | `ws-line-integrals` | Line Integrals | `02_01_LineIntegrals` | `sec_line_int_intro`, `sec_line_int_vf` | in-review |
| 9 | `ws-divergence-curl` | Divergence and Curl | `02_02_Divergence_Curl` | `sec_vector_fields`, `sec_greensthm` | in-review |
| 10 | `ws-path-independence` | Path Independence and Conservative Fields | `02_03_PathIndependence` | `sec_line_int_vf` | in-review |
| 11 | `ws-greens-theorem` | Green's Theorem | `02_04_Greens_Theorem` | `sec_greensthm` | in-review |

## Section 3 — Surface Integrals, Stokes', and the Divergence Theorem

| # | worksheet slug | title | old deck(s) | book section(s) | status |
|---|---|---|---|---|---|
| 12 | `ws-surface-integrals` | Parametrized Surfaces and Surface Integrals | `03_01_SurfaceIntegrals` | `sec_parametric_surfaces`, `sec_surface_area`, `sec_surface_integral` | in-review |
| 13 | `ws-divergence-theorem` | The Divergence Theorem | `03_02_DivergenceTheorem` | `sec_stokes_divergence` | in-review |
| 14 | `ws-stokes-theorem` | Stokes' Theorem | `03_03_StokesTheorem` | `sec_stokes_divergence` | in-review |

## Section 4 — Fourier Series and Related Topics

No coursebook backing — the APEX adaptation does not cover Fourier
series / complex variables / PDEs, so these worksheets are sourced from
the decks plus new material (flag figure/exercise sourcing in each C2).

| # | worksheet slug | title | old deck(s) | book section(s) | status |
|---|---|---|---|---|---|
| 15 | `ws-fourier-intro` | Introduction to Fourier Series | `05_01_FourierIntro` | — (none) | todo |
| 16 | `ws-fourier-series` | Computing Fourier Series | `05_02_FourierSeries`, `05_00_FourierSeriesSummary` | — (none) | todo |
| 17 | `ws-ode-review` | Review of ODEs for Fourier Methods | `05_03_ODE_Review` | — (none) | todo |
| 18 | `ws-fourier-des` | Fourier Series and Differential Equations | `05_04_Fourier_Series_Diff_Eqns` | — (none) | todo |
| 19 | `ws-forced-oscillations` | Forced Oscillations | `05_05_ForcedOscillations` | — (none) | todo |
| 20 | `ws-complex-variables` | Introduction to Complex Variables | *(no deck — from scratch)* | — (none) | todo |

---

## Coverage check

- **Every 2015 syllabus topic is covered.** Vector Analysis → Sections
  1–3; Fourier series / complex variables / PDEs → Section 4 (PDEs enter
  through `ws-fourier-des` / `ws-forced-oscillations`).
- **Added prerequisite support (not a 2015 syllabus topic).** Section 0
  reviews the multivariable calculus MA 301 builds on — `ma301-syllabus-2015.md`
  lists this as prerequisite (MA 215), so it sits outside the syllabus
  topic list and is included only as a refresher.
- **Every Beamer deck in `source/notes/legacy/` maps to a row** (the
  `05_00` summary folds into `ws-fourier-series`; the two `1-x-notes-*`
  drafts fold into the corresponding Section 1 rows).
- **No orphan `ws-*.ptx`:** every worksheet file in
  `source/notes/` is `<xi:include>`d by `source/notes.ptx`.

## Open questions for the instructor

1. **Foundational multivariable units — RESOLVED.** Per the instructor,
   the GLN includes **review** worksheets for the important prerequisite
   topics; these are now **Section 0** (R1 graphs and level sets, R2
   partial derivatives, R3 double integrals, R4 triple integrals).
   Deliberately excluded as standalone reviews (less central to vector
   analysis): the multivariable chain rule (`sec_multi_chain`), extreme
   values (`sec_multi_extreme_values`), Lagrange multipliers
   (`sec_lagrange`), and change of variables (`sec_transformations`). Say
   the word if you'd like any of these added as a Section 0 row.
2. **Limits/continuity review — SHELVED.** Per the instructor, held
   pending a decision on whether MA 301 gives an epsilon–delta treatment
   of multivariable limits. `sec_multi_limit` is therefore not mapped to
   any Section 0 row for now; R1 covers the visualization side of
   `sec_multi_intro` only. (The existing `ws-function-notation` remains
   the single function-notation review; R1 is retitled "Graphs and Level
   Sets" so it is a distinct geometry topic, not a second functions
   review.)
3. **Deck-to-meeting granularity.** A few decks may each want two class
   meetings (e.g. `05_04_Fourier_Series_Diff_Eqns`); per the C2
   acceptance criteria I'll propose any such split in that worksheet's PR
   rather than pre-committing here.
4. **`ws-vector-fields` sourcing — RESOLVED.** Row 7 has no dedicated
   deck (vector fields appear inside the gradient and line-integral
   decks), so it was drafted from the coursebook `sec_vector_fields`
   (definition, del operator, divergence, curl). Say the word if you'd
   rather it had instead been folded into `ws-gradient` or
   `ws-line-integrals`.
