# .github

Files that hold for the whole [GTKintosh](https://github.com/GTKintosh) organization.

| Path | What it is |
|---|---|
| `profile/README.md` | The page of the organization |
| `CONTRIBUTING.md`, `PULL_REQUEST_TEMPLATE.md`, `SECURITY.md` | Defaults for every repository without its own |
| `.github/workflows/conventions.yml` | The check of pull request titles; the `ci.yml` of each repository calls it |

GitHub shows the profile and uses the defaults because this repository is public. Issue forms belong
to the repository whose parts they name, so they are not here.

```bash
just lint
```

GPL-3.0-or-later, as the desktop.
