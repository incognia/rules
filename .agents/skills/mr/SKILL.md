---
name: mr
description: "Open a merge request on GitLab or a pull request on GitHub from the current branch, with the title and description derived from the real commits and the reviewers taken from the arguments, the repository or the company context in ~/rules/.env. Usage: /mr [target-branch] [draft] [@reviewer ...]"
---

# Merge request or pull request

## When to use

When the working branch already has its commits (after `/changelogger` and `/commit`) and the request must be opened for review, for example `/mr`, `/mr main`, `/mr main draft` or `/mr @reviewer`. It opens a merge request with `glab` on GitLab and a pull request with `gh` on GitHub; below, «request» means either.

## Arguments (optional)

- **Target branch:** by default, the default branch of `origin` (`git symbolic-ref refs/remotes/origin/HEAD`); if it cannot be resolved, `main`.
- **`draft`:** opens the request as a draft (`--draft`).
- **`@reviewer ...`:** one or more forge usernames; they take precedence over every other source.

## Reviewers

Reviewers are never guessed. They come from the first source that names any:

1. the `@reviewer` arguments;
2. a reviewers section of the repository's `AGENTS.md`, or its `CODEOWNERS` for the changed paths;
3. the company context in `MR_CONTEXTS` whose prefix matches `origin`;
4. otherwise, ask the user who should review; «no reviewer» is a valid answer.

Never copy a reviewer from another repository, an earlier request or these rules.

## Company context (`~/rules/.env`)

A company's reviewers and name **never** go in tracked files (this repository is public): they are read from `MR_CONTEXTS` in `~/rules/.env` (untracked, mode 600; template in `.env.example`).

```text
MR_CONTEXTS=<company>|<origin prefix>|<reviewer>[+<reviewer>...][,<company>|<prefix>|<reviewers>...]
```

- **`<origin prefix>`:** normalised `host/group[/subgroup]`, with no scheme, no `git@` and no `.git` (for example `gitlab.com/<group>`).
- **`<reviewer>`:** forge username, without `@`; several separated by `+`.
- The context whose prefix matches the repository's normalised `origin` is used; if several match, the longest one.

## Instructions

1. **Read the context without exposing the `.env`:** extract only `MR_CONTEXTS` (for example, `grep '^MR_CONTEXTS=' ~/rules/.env`); never print the whole file or other keys.
2. **Detect the platform and the context:**
   - normalise `git remote get-url origin` (`git@host:group/repo.git` and `https://host/group/repo.git` → `host/group/repo`);
   - platform from the host: `github.com` → GitHub (`gh`); `gitlab.com` or a self-hosted GitLab → GitLab (`glab`); an unknown host → ask which forge it is;
   - project (`owner/repo` or `group/subgroup/repo`) derived from `origin`, never from the CLI's default repository: in a fork, `gh` resolves to the upstream repository;
   - check that the CLI is logged in (`gh auth status` or `glab auth status`); if not, stop and ask the user to log in themselves;
   - if the repository has an `upstream` remote, ask whether the request targets the fork or the original repository;
   - resolve the reviewers in the order of «Reviewers»; a company context is picked by longest prefix.
3. **Validate the state of the branch:**
   - the current branch is not the target branch;
   - the working tree is clean (if there are changes, suggest `/changelogger` and `/commit` first);
   - there are commits ahead of `origin/<target>` (`git fetch` before comparing); if there are none, stop;
   - if the branch has no upstream, publish it with `git push -u origin <branch>`; if it is ahead, `git push`;
   - if a request is already open for the branch (`glab mr list --source-branch <branch>` or `gh pr list --repo <project> --head <branch> --state open`), show its link and stop without duplicating it.
4. **Respect the repository's policy:** if the repository's `AGENTS.md` defines which changes go straight to the main branch without a merge request (for example, documentation only) and every file of the branch (`git diff --name-only origin/<target>...HEAD`) falls in that category, say so and ask before opening the merge request.
5. **Derive the title and description from the real commits** (`git log origin/<target>..HEAD`):
   - **title:** with one commit, its subject as is; with several, one Conventional Commits subject that sums them up, in international English (UK), like the commits;
   - **description:** in the repository's primary language (the same detection as `/changelogger`): what it does, why and how it was validated; main source, the new entries of today's block in `CHANGELOG.md` and the commit bodies; never invent validation that did not happen;
   - if the tool or the environment defines an attribution line for pull or merge request descriptions, end the description with it;
   - write the description to a temporary file; never pass it through an editor.
6. **Create the request:**

   GitLab:

   ```bash
   glab mr create --source-branch <branch> --target-branch <target> \
     --title "<title>" --description "$(cat <file>)" \
     [--reviewer <reviewer>[,<reviewer>...]] [--draft] --yes
   ```

   GitHub, always with `--repo`:

   ```bash
   gh pr create --repo <owner/repo> --base <target> --head <branch> \
     --title "<title>" --body-file <file> \
     [--reviewer <reviewer>[,<reviewer>...]] [--draft]
   ```

   For a request from a fork to the original repository, `--repo` names the original and `--head` is `<fork-owner>:<branch>`.
7. **Verify:** `glab mr view <iid>` or `gh pr view <number> --repo <owner/repo>` shows it open, with the right target branch and reviewers. Report the link, the title and the reviewers; do not notify anyone by chat or email (the user decides that).

## Critical rules

- Reviewers come only from the sources of «Reviewers», in that order; when none names any, ask. Never copy a reviewer from another repository, an earlier request or these rules.
- On GitHub every `gh` command carries `--repo` with the project derived from `origin`; without it, in a fork the pull request would land in somebody else's repository.
- Never print, log or commit the contents of `~/rules/.env`.
- Non-interactive commands only (`--yes` on GitLab, title and description always given, description from a file); never editors.
- Do not merge, approve or close the request: this skill only opens it. The `/mr` invocation is the authorisation to publish the branch and open it; on any warning (dirty tree, branch without commits, repository policy, ambiguous context), stop and ask.
- Title in international English (UK) and description in the repository's primary language; never mix languages inside the description.
- The conversation with the user stays in Spanish Mexican.

## References

- Previous flow: `/changelogger` and `/commit` (`~/rules/cot/changelog.md`, `~/rules/cot/committing.md`)
- Platform and project detection from `origin`: `/release` (`~/rules/cot/release.md`)
- Credentials and sensitive data: `~/rules/.env` (template `.env.example`)
