## Stage 1: Foundation

### What was built
- Verified toolchain inside WSL2 Ubuntu 24.04.
- Created the repository `~/project/status-monitor` (branch `main`).
- Folder skeleton: `app/ nginx/ monitoring/ ansible/ docs/ scripts/ .github/workflows/`
  (each holds a `.gitkeep` so Git tracks empty folders).
- Base files: `.gitignore` (secrets-first), `.editorconfig` (LF line endings),
  `README.md`, `Makefile` (with a self-documenting `help` target).
- First commit using Conventional Commits: `chore: initialize project foundation`.

### Tool versions
| Tool | Version |
| --- | --- |
| Git | 2.43.0 |
| Docker | 29.10.1 |
| Docker Compose | v5.8.1 |
| GNU Make | 4.3 |
| nvm | 0.40.6 |
| Node.js | v26.14.0 (via nvm) |
| npm | 11.21.3 |

### Key commands
```bash
git init -b main                       # create repo with branch main
git check-ignore -v .env secrets/x     # prove secrets are ignored
git status -s                          # review staged files
git ls-files | grep -Ei '\.env|secret|\.pem|\.key'   # no secrets tracked
git commit -m "chore: ..." -m "body"   # Conventional Commits
docker run --rm hello-world            # verify Docker Engine
```

### Problems and solutions
| Problem | Cause | Solution |
| --- | --- | --- |
| `npm` found but `node` missing | WSL picked up the Windows npm via PATH (`/mnt/c/...`) | Installed Node inside Linux with nvm; confirmed with `which node` / `which npm` (both under `~/.nvm`) |
| Ubuntu apt offers only Node 18 | Repo ships an old, unsupported version | Used nvm (pinned install script v0.40.6) and `nvm install --lts` |
| Makefile tabs lost on copy-paste | Phones and editors convert tabs to spaces | Wrote recipes with 4 spaces, then `sed -i 's/^    /\t/' Makefile` |
| Windows editors may add CRLF | Different default line endings | `.editorconfig` with `end_of_line = lf`; checked with `cat -A` |

### Security notes
- `.gitignore` blocks `.env*`, `secrets/`, `*.pem`, `*.key`, `*.crt`, Ansible vault password files; `.env.example` is explicitly allowed.
- Commits use the GitHub `noreply` email, so no personal email is exposed in the public repo.
