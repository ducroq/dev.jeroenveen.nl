#!/bin/sh
# Check the countable state claims in MEMORY.md and CLAUDE.md against the repo.
#
# Ported from dsp-workshop/tests/verify_state.sh on 2026-08-27, after a /curate
# pass found this repo had NO `<!-- verify: -->` annotations at all: every state
# claim here was unverifiable by construction. The row claiming "8 projects ...
# VISIBLE_PROJECT_COUNT = 2" had been wrong (9 and 3) with nothing able to catch
# it, while the sibling repo's runner caught its own stale count in seconds.
#
# Usage:  sh scripts/verify-state.sh [check ...]     (no args = run all)
# Called by the `<!-- verify: ... -->` annotations in MEMORY.md.
#
# Writing rules for anything added here, learned the hard way in the sibling
# repo (see its gotcha log, "verify-command rot", 7 recurrences):
#   - print evidence, never a bare verdict word; the disposition is the EXIT CODE
#   - after writing a check, break its input on purpose and confirm it goes red
#   - a check that passes in silence is indistinguishable from one that never ran
#   - parse a quantity that MOVES when the thing fails (a pass-count does not)
#   - read the expected value FROM the claim where you can, rather than
#     hardcoding it here; a literal means the checker and the document can
#     disagree about which is authoritative
set -u

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT" || exit 2
RAN=0 PASSED=0 FAILED=0 CANNOT=0

want() { # want <label> <expected> <actual>
    RAN=$((RAN + 1))
    if [ -z "$2" ] || [ -z "$3" ]; then   # empty = empty is a missing input, not a match
        printf 'FAIL  %s: nothing to compare (claimed "%s", found "%s")\n' "$1" "$2" "$3"; FAILED=$((FAILED + 1))
    elif [ "$2" = "$3" ]; then
        printf 'PASS  %s = %s\n' "$1" "$3"; PASSED=$((PASSED + 1))
    else
        printf 'FAIL  %s = %s (claimed %s)\n' "$1" "$3" "$2"; FAILED=$((FAILED + 1))
    fi
}

# Read the number MEMORY.md claims, so the claim is authoritative and a correct
# edit to the document does not read as a failure.
claimed() { grep -oE "$1" MEMORY.md | head -1 | grep -oE '[0-9]+' | head -1; }

check_projects() {
    actual=$(grep -c "^    title: '" src/pages/index.astro)
    want "projects in the array" "$(claimed '\*\*[0-9]+ projects\*\*')" "$actual"
}

check_visible_projects() {
    actual=$(grep -oE 'VISIBLE_PROJECT_COUNT = [0-9]+' src/pages/index.astro | grep -oE '[0-9]+')
    want "VISIBLE_PROJECT_COUNT" "$(claimed 'VISIBLE_PROJECT_COUNT = [0-9]+')" "$actual"
}

check_articles() {
    # The registry is the ground truth for what /writing/ lists.
    reg=$(grep -c "^    slug: '" src/data/writing.ts)
    pages=$(find src/pages/writing -maxdepth 1 -name '*.astro' ! -name 'index.astro' | wc -l | tr -d ' ')
    want "article pages vs registry entries" "$reg" "$pages"
}

check_emdash() {
    # New prose only: lines added since this branch left origin/main, plus untracked
    # files. Exempt: headings ("## Date — Title" is the logs' format), the page title
    # suffix ("X — dev.jeroenveen.nl"), "(—)" where the rule names the character, code
    # spans, and "> " quotes in external-comments.md. Not scanned: archive,
    # which holds text quoted from outside. src/pages/index.astro is
    # not scanned either: card titles there use "Name — Tagline".
    RAN=$((RAN + 1))
    cannot() { printf 'CANNOT VERIFY  em-dashes: %s\n' "$1"; CANNOT=$((CANNOT + 1)); rm -f "${t:-}" "${t:-}.u"; }
    t=$(mktemp) || { t=; cannot 'mktemp failed'; return; }
    base=$(git merge-base origin/main HEAD 2>/dev/null) || { cannot 'git, or its origin/main, is not available'; return; }
    set -- '*.md' 'src/pages/writing/*.astro' 'src/data/writing.ts' \
           ':!memory/archive'
    git -c core.quotePath=false diff -U0 --no-color --no-ext-diff "$base" -- "$@" >"$t" 2>/dev/null \
        || { cannot 'git diff failed'; return; }
    git -c core.quotePath=false ls-files --others --exclude-standard -- "$@" >"$t.u" 2>/dev/null \
        || { cannot 'git ls-files failed'; return; }
    while IFS= read -r f; do
        [ -r "$f" ] || { cannot "cannot read untracked $f"; return; }
        { printf 'diff --git\n+++ b/%s\n@@\n' "$f"; sed 's/^/+/' "$f"; } >>"$t"
    done <"$t.u"
    out=$(awk '
        /^diff --git/ { hdr = 1; next }
        hdr && /^\+\+\+ / { file = substr($0, 7); next }
        /^@@/ { hdr = 0; next }
        hdr || !/^\+/ { next }
        { n++; line = substr($0, 2); text = line; gsub(/\(—\)|`[^`]*`|— dev\.jeroenveen\.nl/, "", text)
          if (text !~ /—|&mdash;|&#8212;/) next
          if (line ~ /^#+ /) next
          if (file == "memory/external-comments.md" && line ~ /^> /) next
          print "  " file ": " substr(line, 1, 120) }
        END { print n + 0 }' "$t") || { cannot 'awk failed'; return; }
    rm -f "$t" "$t.u"
    n=$(printf '%s\n' "$out" | tail -n 1); hits=$(printf '%s\n' "$out" | sed '$d')
    if [ -z "$hits" ]; then
        printf 'PASS  em-dashes in new prose = none (%s new lines read)\n' "$n"; PASSED=$((PASSED + 1))
    else
        printf 'FAIL  em-dashes in new prose:\n%s\n' "$hits"; FAILED=$((FAILED + 1))
    fi
}

check_gotcha_entries() {
    # Reconciled two ways: headings and bodies must agree, so a heading-level
    # mistake cannot return a plausible number.
    h=$(grep -cE '^### ' memory/gotcha-log.md)
    b=$(grep -c '^\*\*Problem\*\*' memory/gotcha-log.md)
    RAN=$((RAN + 1))
    if [ "${b:-0}" -gt 0 ] && [ "${h:-0}" -eq "$b" ]; then
        printf 'PASS  gotcha entries (bodies) = %s, entry headings = %s (both include the template)\n' "$b" "$h"
        PASSED=$((PASSED + 1))
    else
        printf 'FAIL  gotcha entry headings (%s) and bodies (%s) differ, or there are none\n' "${h:-0}" "${b:-0}"
        FAILED=$((FAILED + 1))
    fi
}

check_hypotheses_open() {
    actual=$(awk '/^## Open/,/^## Resolved/' memory/hypothesis-log.md | grep -c '^### ')
    RAN=$((RAN + 1))
    if ! grep -q '^## Open' memory/hypothesis-log.md || ! grep -q '^## Resolved' memory/hypothesis-log.md; then
        printf 'FAIL  hypotheses: log missing, or its Open/Resolved headings changed\n'
        FAILED=$((FAILED + 1)); return
    fi
    dated=$(awk '/^## Open/,/^## Resolved/' memory/hypothesis-log.md \
            | grep -cE 'Review by:\*\* [0-9]{4}-[0-9]{2}-[0-9]{2}')
    if [ "$dated" -lt "$actual" ]; then
        printf 'FAIL  hypotheses: %s open but only %s with a Review by date\n' "$actual" "$dated"
        FAILED=$((FAILED + 1)); return
    fi
    overdue=$(awk '/^## Open/,/^## Resolved/' memory/hypothesis-log.md \
              | grep -oE '\*\*Review by:\*\* [0-9]{4}-[0-9]{2}-[0-9]{2}|Review by:\*\* [0-9]{4}-[0-9]{2}-[0-9]{2}' \
              | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' \
              | awk -v today="$(date +%F)" '$0 < today' | wc -l | tr -d ' ')
    dormant=$(grep -c 'Status:\*\* \*\*dormant\*\*' memory/hypothesis-log.md)
    printf 'PASS  hypotheses open = %s (%s past Review by, %s dormant)\n' "$actual" "$overdue" "$dormant"
    PASSED=$((PASSED + 1))
}

check_build() {
    RAN=$((RAN + 1))
    if [ ! -d node_modules ] || ! command -v npm >/dev/null 2>&1; then
        printf 'CANNOT VERIFY  astro build: npm or node_modules absent (run npm install)\n'; CANNOT=$((CANNOT + 1)); return
    fi
    if npm run build >/dev/null 2>&1; then
        printf 'PASS  astro build = clean\n'; PASSED=$((PASSED + 1))
    else
        printf 'FAIL  astro build = failing\n'; FAILED=$((FAILED + 1))
    fi
}

check_hosting() {
    # MEMORY.md and CLAUDE.md say GitHub Pages serves the site. They said Netlify for months.
    RAN=$((RAN + 1))
    claim=$(grep -c 'hosted on GitHub Pages' MEMORY.md)
    server=$(curl -sI -m 10 https://dev.jeroenveen.nl 2>/dev/null | tr -d '\r' | sed -n 's/^[Ss]erver: //p')
    if [ -z "$server" ]; then
        printf 'CANNOT VERIFY  hosting: no answer from dev.jeroenveen.nl\n'; CANNOT=$((CANNOT + 1))
    elif [ "$claim" -gt 0 ] && [ "$server" = "GitHub.com" ]; then
        printf 'PASS  hosting: live server = %s\n' "$server"; PASSED=$((PASSED + 1))
    else
        printf 'FAIL  hosting: live server = %s, MEMORY.md lines claiming GitHub Pages = %s\n' "$server" "$claim"; FAILED=$((FAILED + 1))
    fi
}

check_dead_refs() {
    # Every backticked .md/.py path named in CLAUDE.md or docs/workflows/ must resolve
    # somewhere, unless a placeholder marker follows it.
    refs=$(cat CLAUDE.md docs/workflows/*.md | sed 's/`[^`]*` <!-- placeholder -->//g' \
        | grep -oE '`[a-zA-Z0-9_./-]+\.(md|py)`')
    missing=$(printf '%s\n' "$refs" | tr -d '`' | sort -u \
        | while read -r f; do
            find . -name "$(basename "$f")" -not -path './node_modules/*' \
                 -not -path './.git/*' -not -path './dist/*' -print -quit 2>/dev/null \
                 | grep -q . || echo "$f"
          done)
    RAN=$((RAN + 1))
    if [ ! -s CLAUDE.md ] || [ -z "$refs" ]; then
        printf 'FAIL  file references: none extracted, so nothing was checked\n'; FAILED=$((FAILED + 1))
    elif [ -z "$missing" ]; then
        printf 'PASS  CLAUDE.md and docs/workflows file references = all resolve\n'; PASSED=$((PASSED + 1))
    else
        printf 'FAIL  CLAUDE.md or docs/workflows names files that do not exist: %s\n' "$(echo "$missing" | tr '\n' ' ')"
        FAILED=$((FAILED + 1))
    fi
}

check_read_surface() {
    # What a session reads must not grow back. Over budget: prune or archive, do not raise it.
    # Measured 2026-12-17: memory 14.8k, start 13.9k characters, handoff 1.9k bytes.
    RAN=$((RAN + 1))
    mem=$(find memory -name '*.md' ! -path '*/archive/*' -exec cat {} + | wc -m | tr -d ' ')
    start=$(cat CLAUDE.md MEMORY.md | wc -m | tr -d ' ')
    hand=$(sed -n '/^## Next session/,/^## Current State/p' MEMORY.md | wc -c | tr -d ' ')
    line="memory = $mem of 18000, CLAUDE.md + MEMORY.md = $start of 15000 characters, handoff = $hand of 2500 bytes"
    if [ "$mem" -gt 0 ] && [ "$hand" -gt 0 ] && [ "$mem" -le 18000 ] && [ "$start" -le 15000 ] && [ "$hand" -le 2500 ]; then
        printf 'PASS  read surface: %s\n' "$line"; PASSED=$((PASSED + 1))
    else
        printf 'FAIL  read surface: %s\n' "$line"; FAILED=$((FAILED + 1))
    fi
}

ALL="projects visible_projects articles emdash gotcha_entries hypotheses_open dead_refs read_surface hosting build"
for c in ${*:-$ALL}; do
    case " $ALL " in *" $c "*) "check_$c" ;;
       *) printf 'FAIL  unknown check: %s\n' "$c"; FAILED=$((FAILED + 1)); RAN=$((RAN + 1)) ;;
    esac
done

printf 'ran %d checks: %d passed, %d failed, %d could not run\n' "$RAN" "$PASSED" "$FAILED" "$CANNOT"
# Exit 1 = a claim is wrong or its input is missing; 2 = nothing failed, but a check could not run.
[ "$FAILED" -eq 0 ] || exit 1
[ "$CANNOT" -eq 0 ] || exit 2
