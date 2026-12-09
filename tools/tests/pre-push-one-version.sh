#!/usr/bin/env bash
# Run: bash tools/tests/pre-push-one-version.sh [HOOK...]
# Real `git push` against local bare remotes. By default it checks the skeleton's
# hook and this repository's own copy; pass paths to check others.
#
# The hook is copied OUTSIDE the work tree and enabled with core.hooksPath. The
# 1.14.17 harness learned why: a hook inside the tree was committed by the
# test, deleted by a checkout, and "accepted" then meant "no hook ran". Every
# push here must also print a `pre-push:` line, or the case fails.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
[ "$#" -gt 0 ] || set -- "$ROOT/templates/skeleton/tools/git-hooks/pre-push" "$ROOT/tools/git-hooks/pre-push"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

FAILED=0
ok() { printf '  ok  %s\n' "$1"; }
bad() { printf 'FAIL  %s\n' "$1" >&2; FAILED=1; }

commit() {   # commit VERSION MESSAGE: version.md says VERSION, subject "VERSION - MESSAGE"
  printf '%s\n' "$1" > "$W/version.md"
  printf '%s\n' "$2" >> "$W/notes.txt"
  git -C "$W" add version.md notes.txt
  git -C "$W" commit -q -m "$1 - $2"
}
push() {     # push REFSPEC: sets OUT and RC; a push with no pre-push line fails the case
  RC=0
  OUT="$(git -C "$W" push origin "$@" 2>&1)" || RC=$?
  grep -q 'pre-push:' <<<"$OUT" || bad "no pre-push line for 'git push origin $*' — the hook did not run"
}
remote_head() { git --git-dir="$R" rev-parse "refs/heads/$1"; }

for HOOK in "$@"; do
  name="${HOOK#"$ROOT"/}"
  echo "== $name"
  mkdir -p "$TMP/$name.hooks"
  cp "$HOOK" "$TMP/$name.hooks/pre-push"
  chmod +x "$TMP/$name.hooks/pre-push"
  R="$TMP/$name.remote.git" W="$TMP/$name.work"
  git init -q --bare -b master "$R"
  git init -q -b master "$W"
  git -C "$W" remote add origin "$R"
  commit 1.0.0 "start"
  git -C "$W" push -q origin master 2>/dev/null
  git -C "$W" fetch -q origin
  git -C "$W" remote set-head origin master
  git -C "$W" config core.hooksPath "$TMP/$name.hooks"

  commit 1.0.1 "one bump"
  push master
  [ "$RC" -eq 0 ] && [ "$(remote_head master)" = "$(git -C "$W" rev-parse HEAD)" ] \
    && ok "one version in one push is accepted" || bad "one version in one push: rc=$RC $OUT"

  commit 1.0.2 "bump"; commit 1.0.2 "same version, second commit"
  push master
  [ "$RC" -eq 0 ] && ok "two commits sharing one version are accepted" || bad "shared version: rc=$RC $OUT"

  commit 1.0.3 "first of two"; last103="$(git -C "$W" rev-parse --short=12 HEAD)"
  commit 1.0.3 "still 1.0.3"; last103="$(git -C "$W" rev-parse --short=12 HEAD)"
  commit 1.0.4 "second version"; tip="$(git -C "$W" rev-parse --short=12 HEAD)"
  before="$(remote_head master)"
  push master
  if [ "$RC" -ne 0 ] && grep -q 'REJECTED — this push carries 2 versions: 1.0.3 1.0.4' <<<"$OUT" \
     && [ "$(remote_head master)" = "$before" ]; then
    ok "two versions in one push are refused, and the remote does not move"
  else
    bad "two versions in one push: rc=$RC $OUT"
  fi
  printed="$({ grep -E '^ +git push origin [0-9a-f]+:master' <<<"$OUT" || true; } | awk '{print $4}' | tr '\n' ' ')"
  [ "$printed" = "$last103:master $tip:master " ] \
    && ok "the refusal names each version's last commit, oldest first" \
    || bad "printed pushes: '$printed', expected '$last103:master $tip:master '"
  for spec in $printed; do
    push "$spec"
    [ "$RC" -eq 0 ] || bad "the printed 'git push origin $spec' was refused: $OUT"
  done
  [ "$(remote_head master)" = "$(git -C "$W" rev-parse HEAD)" ] \
    && ok "following the printed pushes lands both versions" || bad "remote did not reach the tip"

  git -C "$W" checkout -q -b topic
  commit 1.0.5 "topic a"; commit 1.0.6 "topic b"
  push topic
  [ "$RC" -eq 0 ] && ok "a topic branch with two versions is not this hook's business" \
    || bad "topic branch: rc=$RC $OUT"
  git -C "$W" checkout -q master

  commit 1.0.4 "duplicate"
  push master
  [ "$RC" -ne 0 ] && grep -q 'is already on master' <<<"$OUT" \
    && ok "a duplicate version is still refused" || bad "duplicate: rc=$RC $OUT"
done

[ "$FAILED" -eq 0 ] && echo "all ok" || { echo "FAILED" >&2; exit 1; }
