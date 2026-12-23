# papers

Library of research papers and their code, read across lines of work, so each is downloaded once and
its notes are kept. A "paper" is any technical document read for its method or data: a preprint,
a journal or conference paper, a thesis, a technical report, a dataset's documentation page.

## Layout

| Path | Holds | In git |
|---|---|---|
| `index.md` | One row per paper: id, title, year, source URL, code repos, one-line takeaway | yes |
| `notes/<id>.md` | Notes on the paper and its code: what it does, results, where the code departs from or adds to the paper, the purpose each reading served and the paper's fit to it, the owner's judgements | yes |
| `source/<id>.<ext>` | The whole paper as published, downloaded with `curl`: `.pdf`, or `.html` for a paper published only as a web page | no |
| `text/<id>.txt` | The paper's text, extracted by PyMuPDF in simple mode, which keeps each column of a two-column page in reading order (layout mode interleaves them line by line) | no |
| `code/<id>/<repo>/` | A clone of a code repo for the paper: the authors' own, or another implementation | no |

`<id>` is the arxiv id (`2309.15332`) when the paper has one, otherwise `<first author
surname>-<year>-<first title word>` in lower case (`leroy-2024-grounding`).

## Adding a paper

The source is the most complete version that can be downloaded, in this order: the arXiv PDF
(`https://arxiv.org/pdf/<id>`, its latest version), the publisher's open-access PDF, an author's or
institution's copy of the PDF, then a web page when the paper exists only as one. The index row's
Source column records the URL fetched.

A PDF:

```sh
curl -fsSL -o 'source/<id>.pdf' '<pdf url>'
uvx --from 'pymupdf==2.2' pymupdf gettext -mode simple -output 'text/<id>.txt' 'source/<id>.pdf'
```

A web page:

```sh
curl -fsSL -o 'source/<id>.html' '<page url>'
uvx --from 'pymupdf==2.2' pymupdf gettext -mode simple -output 'text/<id>.txt' 'source/<id>.html'
```

Check that the downloaded file is the paper and not a login, cookie or captcha page before
extracting it.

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
