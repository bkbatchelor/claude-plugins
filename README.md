# claude-plugins

A Claude Code plugin marketplace by bkbatchelor.

## docs-curator

Curates a large, read-only folder of documents (Office, PDF, Markdown, text, JSON, CSV, YAML, XML) into a deduplicated Markdown tree. It drops duplicates and superseded revisions and flags contradictions. Your source folder is never changed.

### What the plugin contains

| Skill | Role |
|-------|------|
| `docs-curator` | The main skill. Run it on a folder of documents. |
| `heavy-file-ingestion` | Required by `docs-curator`. It converts PDF, Word, Excel and PowerPoint files to Markdown. |

Both skills come in the plugin, so you do not install `heavy-file-ingestion` yourself.

### Install

```text
/plugin marketplace add bkbatchelor/claude-plugins
/plugin install docs-curator@bkbatchelor-plugins
```

Then ask Claude to "curate the docs in `<folder>`".

### Prerequisites

The plugin installs none of these. Install them yourself. Windows is not supported; use WSL (Linux inside Windows).

**Required**

| Tool | Why | Arch | macOS (Homebrew) | Debian / Ubuntu |
|------|-----|------|------------------|-----------------|
| `uv` | Runs the skill's Python scripts and fetches Python 3.12 and the pinned libraries | `sudo pacman -S uv` | `brew install uv` | `curl -LsSf https://astral.sh/uv/install.sh \| sh` |
| `poppler` | Provides `pdftotext` and `pdfinfo` for PDFs | `sudo pacman -S poppler` | `brew install poppler` | `sudo apt install poppler-utils` |

The embedding model `BAAI/bge-small-en-v1.5` downloads on first use. If the download fails, set `embedding_backend: tfidf` in `config.yaml`.

**Optional** (scanned PDFs and legacy Office files)

| Tool | Arch | macOS (Homebrew) | Debian / Ubuntu |
|------|------|------------------|-----------------|
| `tesseract` (reads scanned pages) | `sudo pacman -S tesseract tesseract-data-eng` | `brew install tesseract` | `sudo apt install tesseract-ocr` |
| `libreoffice` (converts legacy `.doc`, `.xls`, `.ppt`) | `sudo pacman -S libreoffice-fresh` | `brew install --cask libreoffice` | `sudo apt install libreoffice` |
| `ocrmypdf` | `uv tool install ocrmypdf` | `uv tool install ocrmypdf` | `uv tool install ocrmypdf` |

**Companion skills** (not needed to run `docs-curator`; install them separately if you want the follow-up steps)

| Skill | Use it for |
|-------|-----------|
| `knowledge-graph` | A repeatable pipeline for a repo's graphs. It wraps `docs-curator`. Source: [bkbatchelor/skills](https://github.com/bkbatchelor/skills) |
| `code-graph` | Questions about source code. It reads the front matter that `docs-curator` keeps. Source: [bkbatchelor/skills](https://github.com/bkbatchelor/skills) |
| `graphify` | Building a graph from the curated Markdown. Third-party. Install it from its own project. |

### Check your setup

From the plugin folder:

```bash
uv run --no-project --python 3.12 --with-requirements skills/docs-curator/requirements.txt bash skills/docs-curator/scripts/check_env.sh
```

Exit code 0 means ready. Otherwise it names what is missing. Claude runs this check itself before it starts.

### Upstream

The canonical copies of both skills live in [bkbatchelor/skills](https://github.com/bkbatchelor/skills). This repo holds a vendored copy.

- Synced from commit `a196c62290938e90c56a810faeb531a9475f0692`.
- Refresh with `scripts/sync-upstream.sh [ref]`. It overwrites `skills/`, so re-apply the local patch below afterwards if upstream has not merged it.
- **Local patch (not yet merged upstream):** `docs-curator` looks for `ingest.py` in `$HEAVY_FILE_INGESTION_SCRIPT`, then the sibling `heavy-file-ingestion` folder, then `~/.claude/skills/`. Files changed: `skills/docs-curator/scripts/curate.py`, `SKILL.md` and `README.md`.

## License

MIT. See [LICENSE](LICENSE).
