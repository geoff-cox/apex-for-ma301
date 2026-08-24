# MA 301 — Advanced Mathematics for Scientists and Engineers

The course site and materials for **MA 301** (multivariable/vector
calculus core) at VMI, authored in [PreTeXt](https://pretextbook.org).
The 2015-era LaTeX/Beamer originals are archived read-only in the
`legacy/` directories under `source/` and `assets/`, and are being
modernized into three content streams:

1. **Homepage/syllabus** — `source/homepage.ptx`, a `<book>` holding
   the frontmatter, the syllabus, and the guided notes chapter.
2. **Coursebook** — `source/book.ptx`, an adaptation of *APEX Calculus*
   (CC BY-NC 4.0), pruned to the MA 301 chapter subset.
3. **Guided Lecture Notes (GLN)** — PreTeXt `<worksheet>`s in
   `source/notes/`, one per class meeting. One source tree builds both
   the **student** copy (blanks, no answers) and the **instructor key**
   (everything revealed).

Contributor conventions, verification gates, and the task system live in
[`CLAUDE.md`](CLAUDE.md) and [`checklists/`](checklists/) — read those
before editing. Worksheet authoring rules are in
[`checklists/worksheet-conventions.md`](checklists/worksheet-conventions.md)
(shared byte-identical with `geoff-cox/diff-eqs-course`).

## Layout

```
.
├── CLAUDE.md                <- contributor instructions (read first)
├── assets/                  <- icons/ + legacy/figures/ (2015-era, read-only)
├── checklists/              <- task tracks A–E, M + worksheet conventions
├── docs/                    <- roadmaps, audits, 2015 syllabus transcription
├── project.ptx              <- the build targets (authoritative list)
├── publication/             <- one publication file per target flavor
├── site/                    <- static root landing page for GitHub Pages
└── source/
    ├── homepage.ptx         <- homepage/syllabus entry point
    ├── syllabus.ptx         <- syllabus body
    ├── syllabus/common/     <- shared VMI policy text: never edited
    ├── bookends/            <- docinfo (macros, preambles) + frontmatter
    ├── book.ptx             <- coursebook entry point
    ├── book/                <- APEX chapters (ptx/), bookends, assets
    ├── notes.ptx            <- guided-lecture-notes entry point
    ├── notes/               <- ws-*.ptx worksheets; legacy/ = 2015 decks
    ├── homework/legacy/     <- 2015-era homework (read-only)
    ├── tests/legacy/        <- 2015-era tests (read-only)
    └── legacy/              <- 2015-era formula sheets (read-only)
```

## Building

Requires Python ≥ 3.10 and the pinned PreTeXt CLI
(`pip install -r requirements.txt`; see `python-venv-pretext-guide.md`
for a venv walkthrough). TeX is needed only for PDF output and
`<latex-image>` (TikZ) asset generation.

Targets are defined in `project.ptx` (read it — don't assume names):

| Target     | Output dir | What it is                                       |
|------------|------------|--------------------------------------------------|
| `homepage` | `stu`      | Homepage + syllabus + guided notes, student copy  |
| `key`      | `key`      | The same document, instructor key                 |
| `text`     | `book`     | Coursebook                                        |

All three carry a `deploy-dir`, so all three are built and published on
every deploy. There is no PDF target.

> **The instructor key is published to a public URL.** `key` deploys to
> `…/key/`, and `site/index.html` deliberately does not link it — but an
> unlisted GitHub Pages path is not a protected one. Anyone who guesses
> or is told the URL gets the full answer key. If that is not intended,
> drop `deploy-dir` from the `key` target and build it locally instead.

```
pretext build homepage       # student copy   (make homepage)
pretext build key            # instructor key (make key)
pretext build text           # coursebook     (make book)
pretext build --deploys      # exactly what CI builds (make deploys)
pretext view homepage        # open the most recent build
```

The student/instructor split is driven by the paired
`publication/homepage-pub.ptx` (`<version include="html stu"/>`) and
`publication/key-pub.ptx` (`<version include="html key"/>`) files —
see the worksheet conventions for how `component="stu"` /
`component="key"` pairs work.

## Deployment

`.github/workflows/deploy-pages.yml` builds every target with a
`deploy-dir` in `project.ptx`, stages them with `pretext deploy
--stage-only`, copies `site/` over the top, and publishes to GitHub
Pages on a push to `main`, or on a manual `workflow_dispatch` run
(which can target any branch). Pull requests run the same build as a
check but never publish — there is one Pages site per repo.

## License

The coursebook is adapted from *APEX Calculus*
(<https://apexcalculus.com>), used under CC BY-NC 4.0; its attribution
and license text in `source/book/bookends/` must be preserved.
