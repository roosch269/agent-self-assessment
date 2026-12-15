#!/usr/bin/env bash
# Each gate in tools/asa.py must go red on a fixture built to break it, and the clean tree must pass.
# A gate never shown red is not a gate.
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/asa-test.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
ok()  { pass=$((pass+1)); echo "PASS $1"; }
bad() { fail=$((fail+1)); echo "FAIL $1"; echo "$2" | sed 's/^/    /'; }

fixture() { # fixture NAME: a fresh copy of the repo's source files
  local d="$TMP/$1"; mkdir -p "$d"
  cp -R "$HERE/checks.json" "$HERE/templates" "$HERE/references" "$HERE/tools" "$d/"
  mkdir -p "$d/dist/openclaw"; cp "$HERE/SKILL.md" "$HERE/README.md" "$d/"; cp "$HERE/dist/openclaw/SKILL.md" "$d/dist/openclaw/"
  echo "$d"
}
expect() { # expect NAME WANT_EXIT WANT_TEXT -- args...
  local name="$1" want="$2" text="$3"; shift 4
  local out rc; out=$(python3 "$HERE/tools/asa.py" check "$@" 2>&1); rc=$?
  if [ "$rc" = "$want" ] && printf '%s' "$out" | grep -q -- "$text"; then ok "$name"; else bad "$name (exit $rc)" "$out"; fi
}

D=$(fixture clean)
expect "clean tree passes" 0 "asa check PASSED" -- --root "$D" --today 2026-12-10

D=$(fixture drift); printf '\nextra\n' >> "$D/SKILL.md"
expect "DRIFT: a hand edit to SKILL.md is caught" 1 "RED DRIFT SKILL.md" -- --root "$D" --today 2026-12-10

D=$(fixture drift-readme); sed -i.bak 's/^| C1 | \*\*Scope & Accountability\*\*/| C1 | **Scope**/' "$D/README.md"
expect "DRIFT: a hand edit to README's checks table is caught" 1 "RED DRIFT README.md" -- --root "$D" --today 2026-12-10

D=$(fixture bytes); python3 - "$D/templates/openclaw.md.tmpl" <<'EOF'
import sys; p=sys.argv[1]; open(p,'a').write("x"*400+"\n")
EOF
python3 "$D/tools/asa.py" build --root "$D" >/dev/null
expect "BYTES: a short form over its cap is caught" 1 "RED BYTES" -- --root "$D" --today 2026-12-10

D=$(fixture dated); python3 - "$D/templates/SKILL.md.tmpl" <<'EOF'
import sys; p=sys.argv[1]; s=open(p).read(); open(p,'w').write(s.replace("## Hard rules", "Applies from 2 Aug 2026 under Article 50.\n\n## Hard rules"))
EOF
python3 "$D/tools/asa.py" build --root "$D" >/dev/null
expect "DATED: a date in the skill body is caught" 1 "RED DATED SKILL.md" -- --root "$D" --today 2026-12-10

D=$(fixture stale-row)
# The day after W-EU1's own recheck date, read from the register, so a refresh of the row keeps this test honest.
NEXT=$(python3 -c 'import sys, datetime; l = [x for x in open(sys.argv[1]) if x.startswith("| W-EU1 ")][0]; print(datetime.date.fromisoformat(l.split("|")[8].strip()) + datetime.timedelta(days=1))' "$D/references/REGISTER.md")
expect "STALE: a passed register recheck is caught" 1 "RED STALE register W-EU1" -- --root "$D" --today "$NEXT"

D=$(fixture stale-skill)
expect "STALE: a passed core review date is caught" 1 "RED STALE the core review date" -- --root "$D" --today 2027-05-01

D=$(fixture coverage); sed -i.bak 's/| C9 | 2026-12-10/| C1 | 2026-12-10/; s/| C4, C9 |/| C4 |/; s/| C1, C9 |/| C1 |/' "$D/references/REGISTER.md"
expect "COVERAGE: a check with no register row is caught" 1 "RED COVERAGE C9" -- --root "$D" --today 2026-12-10

D=$(fixture watchlist); python3 - "$D/references/REGISTER.md" <<'PY'
import sys; p = sys.argv[1]; s = open(p).read()
s = s.replace("| C4, C9 |", "| C4 |").replace("| C1, C9 |", "| C1 |").replace("| C9 | 2026-12-10", "| C1 | 2026-12-10")
import re
lines = [re.sub(r"\| — \| (\d{4}-\d\d-\d\d) \| (\d{4}-\d\d-\d\d) \|", r"| C9 | \1 | \2 |", l) if l.startswith("| W-EU1 ") else l for l in s.split("\n")]
open(p, "w").write("\n".join(lines))
PY
if grep -q "^| W-EU1 .*| C9 |" "$D/references/REGISTER.md"; then
  expect "COVERAGE: a watchlist row never counts as support" 1 "RED COVERAGE C9" -- --root "$D" --today 2026-12-10
else bad "COVERAGE watchlist fixture did not apply" ""; fi

D=$(fixture empty-row); sed -i.bak 's/| V4 | 2026-12-10 | 2027-04-09 | https:\/\/www.fca.org.uk\/publications\/policy-statements/| — | 2026-12-10 | 2027-04-09 | https:\/\/www.fca.org.uk\/publications\/policy-statements/' "$D/references/REGISTER.md"
expect "REGISTER: a register row supporting nothing is caught" 1 "RED REGISTER R-UK8 is a register row that supports no check" -- --root "$D" --today 2026-12-10

D=$(fixture register); sed -i.bak 's/| R-GL9 | FSB/| R-GL9 | FSB | extra/' "$D/references/REGISTER.md"
expect "REGISTER: a malformed row is caught" 1 "RED REGISTER references/REGISTER.md" -- --root "$D" --today 2026-12-10

D=$(fixture parity); python3 - "$D/checks.json" <<'PY'
import json, sys; p = sys.argv[1]; d = json.load(open(p))
v2 = [c for c in d["checks"] if c["id"] == "V2"][0]
v2["short"] = v2["short"].replace("purpose, ", "")
open(p, "w").write(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
PY
expect "PARITY: a short line that drops a required term is caught" 1 "RED PARITY V2 short lacks required term 'purpose'" -- --root "$D" --today 2026-12-10

D=$(fixture through); sed -i.bak '/^| R-UK1 /s/| 2027-04-09 |/| 2026-12-20 |/' "$D/references/REGISTER.md"
if grep -q "^| R-UK1 .*| 2026-12-20 |" "$D/references/REGISTER.md"; then
  python3 "$D/tools/asa.py" build --root "$D" >/dev/null
  if grep -q "valid through 2026-12-20" "$D/SKILL.md" && grep -q "valid through 2026-12-20" "$D/dist/openclaw/SKILL.md"; then
    ok "VALID-THROUGH: an earlier register recheck moves the installed stamp"
  else bad "VALID-THROUGH: the stamp did not follow the earliest recheck" "$(grep -h 'valid through' "$D/SKILL.md" "$D/dist/openclaw/SKILL.md")"; fi
  expect "VALID-THROUGH: the gate goes red the day after the stamp" 1 "RED STALE register R-UK1" -- --root "$D" --today 2026-12-21
else bad "VALID-THROUGH fixture did not apply" ""; fi

echo "asa tests: $pass passed, $fail failed"
[ "$fail" = 0 ]
