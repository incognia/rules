#!/usr/bin/env bash
set -euo pipefail

# git-init-context.sh
# Configures a new repository for SSH (never HTTPS) with the right identity.
#
# Non-interactive (same arguments as the /git-init skill):
#   git-init-context.sh <personal|laboral> [key_name] [remote_url] [branch]
#     key_name    SSH key in ~/.ssh/ (default: incognia for personal, kone for laboral);
#                 a value containing / is used as a path
#     remote_url  SSH URL for origin (git@host:org/repo.git or ssh://...); optional
#     branch      default branch (default: main)
#   Example: git-init-context.sh personal incognia git@github.com:incognia/repo.git main
#
# Interactive: run it without arguments and answer the prompts.
#
# New key:
#   git-init-context.sh --new-key <personal|laboral> <key_name> [host]
#     Creates ~/.ssh/<key_name> as ed25519 with the context's email as comment,
#     refuses an existing name, and prints only the public key and the page of
#     the forge (default github.com) where it is registered.
#
# Steps: git init (when the directory is not a repository yet), user.name and
# user.email, core.sshCommand with the key, default branch, origin, and a check
# that the key, offered alone, authenticates on the remote's forge.
#
# Exit codes: 0 = configured (and the key authenticates, when there is a remote),
# 1 = bad arguments, 3 = the key does not exist or does not authenticate on the
# forge, or authenticates as another account than expected.

usage() {
  sed -n '7,19p' "$0" | sed 's/^# \{0,1\}//' >&2
  exit 1
}

CONTEXT="" KEY_NAME="" REMOTE_URL="" BRANCH="" NEW_KEY=0

if [ "${1:-}" = "--new-key" ]; then
  [ "$#" -ge 3 ] && [ "$#" -le 4 ] || usage
  NEW_KEY=1
  CONTEXT="$2"
  KEY_NAME="$3"
  NEW_KEY_HOST="${4:-github.com}"
elif [ "$#" -gt 0 ]; then
  [ "$#" -le 4 ] || usage
  CONTEXT="$1"
  KEY_NAME="${2:-}"
  REMOTE_URL="${3:-}"
  BRANCH="${4:-}"
else
  read -rp "Repository type? [p] Personal / [l] Work (Kabat One) [p]: " answer
  case "${answer:-p}" in
    p|P) CONTEXT="personal" ;;
    l|L) CONTEXT="laboral" ;;
    *) echo "Invalid option. Use 'p' or 'l'." >&2; exit 1 ;;
  esac
fi

case "$CONTEXT" in
  personal)
    NAME="Rodrigo Álvarez"
    EMAIL="incognia@gmail.com"
    DEFAULT_KEY="incognia"
    ORG="incognia"
    ;;
  laboral)
    NAME="Rodrigo Álvarez"
    EMAIL="ralvarez@kabatone.com"
    DEFAULT_KEY="kone"
    ORG="incogniadev"
    ;;
  *)
    echo "Invalid context '$CONTEXT'. Use 'personal' or 'laboral'." >&2
    usage
    ;;
esac

# --- New key: ed25519, never overwriting, only the public half is printed ---
if [ "$NEW_KEY" -eq 1 ]; then
  case "$KEY_NAME" in
    ""|*/*|.*) echo "Give a plain key name, created in ~/.ssh/." >&2; exit 1 ;;
  esac
  KEY="$HOME/.ssh/$KEY_NAME"
  if [ -e "$KEY" ] || [ -e "$KEY.pub" ]; then
    echo "A key named $KEY_NAME already exists; choose another name." >&2
    exit 1
  fi
  mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
  ssh-keygen -q -t ed25519 -N "" -C "$EMAIL" -f "$KEY"
  echo "=== NEW KEY ==="
  echo "Private key: $KEY (never shown)"
  echo "Public key:  $(cat "$KEY.pub")"
  case "$NEW_KEY_HOST" in
    github.com) echo "Register it at: https://github.com/settings/ssh/new" ;;
    *) echo "Register it at: https://$NEW_KEY_HOST/-/user_settings/ssh_keys" ;;
  esac
  echo "==============="
  exit 0
fi

if [ "$#" -eq 0 ]; then
  read -rp "SSH key name in ~/.ssh/ [$DEFAULT_KEY]: " KEY_NAME
  read -rp "Default branch [main]: " BRANCH
  read -rp "Configure 'origin' now? [y/N]: " set_origin
  if [[ "${set_origin:-N}" =~ ^[yYsS]$ ]]; then
    read -rp "Platform [1] GitHub / [2] GitLab [1]: " platform
    read -rp "Repository name (without organisation): " repo
    [ -n "${repo:-}" ] || { echo "A repository name is required." >&2; exit 1; }
    case "${platform:-1}" in
      1) REMOTE_URL="git@github.com:${ORG}/${repo}.git" ;;
      2) REMOTE_URL="git@gitlab.com:${ORG}/${repo}.git" ;;
      *) echo "Invalid platform; use 1 or 2." >&2; exit 1 ;;
    esac
  fi
fi

KEY_NAME="${KEY_NAME:-$DEFAULT_KEY}"
BRANCH="${BRANCH:-main}"
case "$KEY_NAME" in
  */*) KEY="$KEY_NAME" ;;
  *) KEY="$HOME/.ssh/$KEY_NAME" ;;
esac

if ! git check-ref-format --branch "$BRANCH" >/dev/null 2>&1; then
  echo "Invalid branch name: $BRANCH" >&2
  exit 1
fi
if [ -n "$REMOTE_URL" ] && [[ ! "$REMOTE_URL" =~ ^(git@|ssh://) ]]; then
  echo "The remote must be an SSH URL (git@host:org/repo.git or ssh://...), not: $REMOTE_URL" >&2
  exit 1
fi

# --- Repository: initialise here, or require the root of an existing one ---
if top=$(git rev-parse --show-toplevel 2>/dev/null); then
  if [ "$(cd "$top" && pwd -P)" != "$(pwd -P)" ]; then
    echo "Run this from the repository root ($top), not from a subdirectory." >&2
    exit 1
  fi
else
  git init
fi

# --- Identity ---
git config user.name "$NAME"
git config user.email "$EMAIL"

# --- SSH key forced for this repository ---
if [ ! -f "$KEY" ]; then
  echo "WARNING: SSH key not found: $KEY (available keys: ls ~/.ssh/)" >&2
fi
git config core.sshCommand "ssh -i $(printf '%q' "$KEY") -o IdentitiesOnly=yes"

# --- Default branch ---
if git rev-parse --verify -q HEAD >/dev/null; then
  git branch -M "$BRANCH"
else
  # No commits yet: point HEAD at the new branch name.
  git symbolic-ref HEAD "refs/heads/$BRANCH"
fi

# --- Remote ---
if [ -n "$REMOTE_URL" ]; then
  if git remote get-url origin >/dev/null 2>&1; then
    git remote set-url origin "$REMOTE_URL"
  else
    git remote add origin "$REMOTE_URL"
  fi
fi

echo "=== CONFIGURATION ==="
echo "Identity: $(git config user.name) <$(git config user.email)>"
echo "SSH:      $(git config core.sshCommand)"
echo "Remote:   $(git remote get-url origin 2>/dev/null || echo '(not configured)')"
echo "Branch:   $(git symbolic-ref --short HEAD)"
echo "====================="

# --- Key check: the key, offered alone, must authenticate on the remote's forge ---
ORIGIN=$(git remote get-url origin 2>/dev/null || true)
[ -n "$ORIGIN" ] || exit 0

SSH_USER=git SSH_HOST="" SSH_PORT=""
if [[ "$ORIGIN" =~ ^ssh://([^@/]+@)?([^:/]+)(:([0-9]+))?/ ]]; then
  [ -n "${BASH_REMATCH[1]}" ] && SSH_USER="${BASH_REMATCH[1]%@}"
  SSH_HOST="${BASH_REMATCH[2]}"
  SSH_PORT="${BASH_REMATCH[4]:-}"
elif [[ "$ORIGIN" =~ ^([^@/]+)@([^:/]+): ]]; then
  SSH_USER="${BASH_REMATCH[1]}"
  SSH_HOST="${BASH_REMATCH[2]}"
fi
if [ -z "$SSH_HOST" ]; then
  echo "Key check skipped: origin is not an SSH URL ($ORIGIN)." >&2
  exit 0
fi

echo "=== KEY CHECK ($SSH_HOST) ==="
if [ ! -f "$KEY" ]; then
  echo "Result:   FAILED, the key $KEY does not exist."
  echo "Next:     pick a key from ~/.ssh/ or create one with --new-key."
  echo "========================"
  exit 3
fi

KEY_TYPE=$(ssh-keygen -l -f "$KEY" 2>/dev/null | sed -n 's/.*(\([A-Z0-9-]*\))$/\1/p')
echo "Key type: ${KEY_TYPE:-unknown}"

# -F /dev/null and IdentityAgent=none keep the SSH configuration and the agent out of it:
# with them, another key that also authenticates would hide a key that does not.
SSH_OPTS=(-F /dev/null -i "$KEY" -o IdentitiesOnly=yes -o IdentityAgent=none -o BatchMode=yes
          -o StrictHostKeyChecking=accept-new -o ConnectTimeout=15)
[ -n "$SSH_PORT" ] && SSH_OPTS+=(-p "$SSH_PORT")
GREETING=$(ssh "${SSH_OPTS[@]}" -T "$SSH_USER@$SSH_HOST" 2>&1 || true)
FORGE_USER=$(printf '%s\n' "$GREETING" | sed -n -e 's/^Hi \([^!/]*\)!.*/\1/p' -e 's/^Welcome to GitLab, @\([^!]*\)!.*/\1/p' | head -n 1)

if [ -z "$FORGE_USER" ]; then
  echo "Result:   FAILED, the key does not authenticate on $SSH_HOST."
  echo "Next:     register its public key on the forge, or create one with --new-key."
  echo "========================"
  exit 3
fi
echo "Account:  $FORGE_USER"
if [ "$FORGE_USER" != "$ORG" ]; then
  echo "Result:   FAILED, the key belongs to '$FORGE_USER', not to '$ORG' ($CONTEXT context)."
  echo "========================"
  exit 3
fi

if GIT_SSH_COMMAND="ssh ${SSH_OPTS[*]}" git ls-remote origin HEAD >/dev/null 2>&1; then
  echo "Access:   origin answers (git ls-remote origin HEAD)."
else
  echo "Access:   origin does not answer yet: the repository does not exist, is empty or this account lacks access."
fi
echo "Result:   OK"
if [ -n "$KEY_TYPE" ] && [ "$KEY_TYPE" != "ED25519" ]; then
  echo "Advice:   this $KEY_TYPE key works; an ed25519 key is recommended (--new-key). The old key is never deleted."
fi
echo "========================"
