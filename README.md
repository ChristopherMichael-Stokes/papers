# papers

Library of research papers and their code, read across projects, so each is downloaded once and
its notes are kept.

## Layout

| Path | Holds | In git |
|---|---|---|
| `index.md` | One row per paper: id, title, year, projects, code repos, one-line takeaway | yes |
| `notes/<id>.md` | Notes on the paper and its code: what it does, results, where the code departs from or adds to the paper, fit to each project, the owner's comments | yes |
| `pdf/<id>.pdf` | The whole paper, downloaded with `curl` | no |
| `text/<id>.txt` | The paper's text, extracted by PyMuPDF in layout mode | no |
| `code/<id>/<repo>/` | A clone of a code repo for the paper: the authors' own, or another implementation | no |

`<id>` is the arxiv id (`2309.15332`), otherwise `<first author surname>-<year>-<first title
word>` in lower case (`leroy-2024-grounding`).

## Adding a paper

```sh
curl -fsSL -o 'pdf/<id>.pdf' 'https://arxiv.org/pdf/<id>'
uvx --from 'pymupdf==2.2' pymupdf gettext -mode layout -output 'text/<id>.txt' 'pdf/<id>.pdf'
```

The commands need `curl`, `git` and [uv](https://docs.astral.sh/uv/), and run unchanged on Linux,
macOS and Windows (in Git Bash). PyMuPDF is pinned so every machine extracts the same text; its
first run downloads about 90 MiB of dependencies into uv's cache.

Then add its row to `index.md` and create `notes/<id>.md`.

## Adding a paper's code

```sh
git clone --depth 1 '<repo url>' 'code/<id>/<repo>'
git -C 'code/<id>/<repo>' rev-parse HEAD
```

The index row's Code column lists each repo as `<url>@<commit>`, the commit printed above, which
is the one the notes describe. To restore that commit on another machine:

```sh
git init 'code/<id>/<repo>'
git -C 'code/<id>/<repo>' fetch --depth 1 '<repo url>' '<commit>'
git -C 'code/<id>/<repo>' switch --detach FETCH_HEAD
```
