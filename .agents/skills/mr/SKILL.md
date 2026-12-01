---
name: mr
description: "Open a GitLab merge request from the current branch, with the title and description derived from the real commits and the reviewer taken from the company context in ~/rules/.env that matches the repository's origin. Usage: /mr [target-branch] [draft]"
---

# GitLab merge request

## When to use

When the working branch already has its commits (after `/changelogger` and `/commit`) and the merge request must be opened for review, for example `/mr`, `/mr main` or `/mr main draft`.

## Arguments (optional)

- **Target branch:** by default, the default branch of `origin` (`git symbolic-ref refs/remotes/origin/HEAD`); if it cannot be resolved, `main`.
- **`draft`:** opens the merge request as a draft (`--draft`).

## Company context (`~/rules/.env`)

The reviewer and the company **never** go in tracked files (this repository is public): they are read from `MR_CONTEXTS` in `~/rules/.env` (untracked, mode 600; template in `.env.example`).

```text
MR_CONTEXTS=<company>|<origin prefix>|<reviewer>[+<reviewer>...][,<company>|<prefix>|<reviewers>...]
```

- **`<origin prefix>`:** normalised `host/group[/subgroup]`, with no scheme, no `git@` and no `.git` (for example `gitlab.com/<group>`).
- **`<reviewer>`:** GitLab username, without `@`; several separated by `+`.
- The context whose prefix matches the repository's normalised `origin` is used; if several match, the longest one.

## Instructions

1. **Read the context without exposing the `.env`:** extract only `MR_CONTEXTS` (for example, `grep '^MR_CONTEXTS=' ~/rules/.env`); never print the whole file or other keys.
2. **Detect the platform and the context:**
   - normalise `git remote get-url origin` (`git@host:group/repo.git` and `https://host/group/repo.git` → `host/group/repo`);
   - if the host is not GitLab (`github.com` or another), stop: this skill only opens merge requests with `glab`;
   - pick the context by longest prefix; **if none matches, stop and ask for it to be added to `MR_CONTEXTS`**, never guess the reviewer.
3. **Validate the state of the branch:**
   - the current branch is not the target branch;
   - the working tree is clean (if there are changes, suggest `/changelogger` and `/commit` first);
   - there are commits ahead of `origin/<target>` (`git fetch` before comparing); if there are none, stop;
   - if the branch has no upstream, publish it with `git push -u origin <branch>`; if it is ahead, `git push`;
   - if a merge request is already open for the branch (`glab mr list --source-branch <branch>`), show its link and stop without duplicating it.
4. **Respect the repository's policy:** if the repository's `AGENTS.md` defines which changes go straight to the main branch without a merge request (for example, documentation only) and every file of the branch (`git diff --name-only origin/<target>...HEAD`) falls in that category, say so and ask before opening the merge request.
5. **Derive the title and description from the real commits** (`git log origin/<target>..HEAD`):
   - **title:** with one commit, its subject as is; with several, one Conventional Commits subject that sums them up, in international English (UK), like the commits;
   - **description:** in the repository's primary language (the same detection as `/changelogger`): what it does, why and how it was validated; main source, the new entries of today's block in `CHANGELOG.md` and the commit bodies; never invent validation that did not happen;
   - if the tool or the environment defines an attribution line for pull or merge request descriptions, end the description with it;
   - write the description to a temporary file and pass it with `--description "$(cat <file>)"`.
6. **Create the merge request:**

   ```bash
   glab mr create --source-branch <branch> --target-branch <target> \
     --title "<title>" --description "$(cat <file>)" \
     --reviewer <reviewer>[,<reviewer>...] [--draft] --yes
   ```

7. **Verify:** `glab mr view <iid>` shows it open, with the right target branch and the context's reviewers. Report the link, the title and the reviewers; do not notify anyone by chat or email (the user decides that).

## Critical rules

- The reviewer and the company come only from `MR_CONTEXTS`; without a context the flow stops. Never copy a reviewer from another repository, an earlier merge request or these rules.
- Never print, log or commit the contents of `~/rules/.env`.
- Non-interactive commands only (`--yes`, description from a file); never editors.
- Do not merge or approve the merge request: this skill only opens it. The `/mr` invocation is the authorisation to publish the branch and open it; on any warning (dirty tree, branch without commits, repository policy, ambiguous context), stop and ask.
- Title in international English (UK) and description in the repository's primary language; never mix languages inside the description.
- The conversation with the user stays in Spanish Mexican.

## References

- Previous flow: `/changelogger` and `/commit` (`~/rules/cot/changelog.md`, `~/rules/cot/committing.md`)
- Platform and project detection from `origin`: `/release` (`~/rules/cot/release.md`)
- Credentials and sensitive data: `~/rules/.env` (template `.env.example`)
