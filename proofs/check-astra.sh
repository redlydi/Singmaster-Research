#!/usr/bin/env bash
# Usage: bash proofs/check-astra.sh /path/to/banthia-pascal-multiplicity
# The upstream sources and Lean have to be installed as described in the proof.
set -euo pipefail
proof_dir=$(cd -- "$(dirname -- "$0")" && pwd -P)
cd -- "${1:?Pass the directory of the pinned pascal-multiplicity source tree}"
printf '%s\n' '281fb01bd939d23ec9950b775c64238b3e75b2df01960034bf539fbda54fb69b  verification/inputs.sha256' | sha256sum --check
sha256sum --quiet --check verification/inputs.sha256
lean --version | grep -F 'version 4.35.0-rc2,'
lake build Runs.TransportEstimate Runs.PowerLow Runs.PascalIdentity Runs.PascalCount
out=$(mktemp -d "$PWD/.lake/astra-check.XXXXXXXX")
printf 'Export directory %s\n' "$out"
cp -- "$proof_dir/AstraSingmaster.lean" "$out/"
sha256sum "$out/AstraSingmaster.lean"
lake env lean --root="$out" -o "$out/AstraSingmaster.olean" "$out/AstraSingmaster.lean" | tee "$out/lean.log"
for decl in Consecutive.Final.pair_estimate Consecutive.Power.polynomial_weight Astra.singmaster
do
  grep -F "'$decl' depends on axioms:" "$out/lean.log"
done
lake env bash -c 'export LEAN_PATH="$1:$LEAN_PATH"
  exec leanexport AstraSingmaster -- Astra.singmaster' bash "$out" > "$out/target.ndjson"
test -s "$out/target.ndjson"
sha256sum "$out/target.ndjson"

# Some containers lack the /run/user mount point expected by Lake.
# In that case cover /run as well, inside the sandbox only.
if [[ ! -d /run/user && -z "${COMPARATOR_BWRAP:-}" ]]; then
  cat > "$out/check-bwrap" <<'PY'
#!/usr/bin/env python3
import os, sys
args = sys.argv[1:]
for i in range(len(args) - 1):
    if args[i:i+2] == ['--tmpfs', '/run/user']:
        args[i:i] = ['--tmpfs', '/run']
        break
os.execvp('bwrap', ['bwrap', *args])
PY
  chmod 700 "$out/check-bwrap"
  export COMPARATOR_BWRAP="$out/check-bwrap"
fi
lake check --from-export="$out/target.ndjson" --paranoid | tee "$out/replay.log"
