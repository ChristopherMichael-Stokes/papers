# Working in papers

This repo is the owner's library of papers and their code, shared by every project and Claude
profile on the machine. `index.md` and `notes/` are in git; `pdf/`, `text/` and `code/` are local
downloads, ignored by git.

## Rules

- Before downloading a paper, look its id up in `index.md`; a paper already there is read from
  `text/<id>.txt` and `notes/<id>.md`. If its row exists but `pdf/<id>.pdf` is missing on this
  machine, download it again with the commands in `README.md`.
- Download the whole paper with `curl`, never WebFetch: WebFetch stops at 10 MiB and many papers
  are larger. Read the whole extracted text, not a partial copy.
- Commands are the ones in `README.md`: `curl`, `git` and `uvx` exist on Linux, macOS and Windows
  (Git Bash), so they run unchanged on each.
- A repo already cloned is read in place; one listed in the index but missing on this machine is
  restored at its recorded commit with the commands in `README.md`.
- Every paper in `pdf/` has a row in `index.md` and a `notes/<id>.md`, and every row has a notes
  file. Ids follow the rule in `README.md`.
- When a paper has code (linked from the paper, its project page or Papers with Code), clone it
  into `code/<id>/<repo>/` with the commands in `README.md` and record `<url>@<commit>` in the
  index row. The method is read from the code as well as the paper: the paper leaves out
  implementation details, and the code does not always do what the paper says.
- A notes file records: what the paper does, its main results with numbers, a "Code" section per
  repo at its recorded commit, its fit to each project that read it (project name and date), and
  the owner's comments quoted in their words, marked as theirs. Agents' judgements are marked with
  the date and project they were made for.
- The "Code" section lists, each with file path and line numbers at the recorded commit: where the
  code departs from the paper's method, and implementation details the paper leaves out (defaults,
  thresholds, preprocessing, training tricks, undocumented steps).
- Notes are added to, never rewritten: a later reading appends a dated section.
- Index rows stay in id order.

## Commands

| Task | Command |
|---|---|
| Install the pre-commit hook | `make setup` |
| All checks (whitespace, large files, secrets, typos, Markdown, Makefile) | `make check` |
| Update hook versions | `make update-hooks` |

`make check` runs prek on tracked files only; stage new files with `git add -N` first so they are
checked.
