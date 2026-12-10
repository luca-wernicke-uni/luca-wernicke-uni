# Luca Wernicke: Uni Projects

This monorepo holds all my university projects, one folder per project. The projects use different stacks (plain HTML, REST APIs, fullstack apps), so each folder is self-contained and has its own README, dependencies and run instructions.

## Projects in this monorepo

| Folder              | Project                                    | Type      | Stack    |
| ------------------- | ------------------------------------------ | --------- | -------- |
| [ulo12](ulo12/)     | FitPoint Venlo: database and REST API      | REST API  | PostgreSQL, Flyway, PostgREST (Docker) |

<!-- Add a row for each new project. -->

## Monorepo conventions

- **One folder per project**, named after the course, plus a short description if needed (for example `ulo13-html-site`).
- **No shared root tooling.** The monorepo has no root `package.json` or build tool such as Turborepo; each project manages its own dependencies (`package.json`, `requirements.txt`, `pom.xml`, …) inside its folder.
- **Submitted versions are tagged** as `<folder>-final` (for example `git tag ulo12-final`), so the graded version can always be found.
- **Secrets stay out of git.** Use a `.env` file (ignored) and commit a `.env.example` with placeholder values.
