#!/bin/zsh
# Records real xctrace fixtures from the HitchyCart sample app on a temporary,
# headless simulator, then deletes the simulator. Fixture text files land in
# Tests/TraceLensCoreTests/Fixtures/<xcode-version>-sim/.
#
# Usage: scripts/record-fixtures.sh [--skip-record]
set -euo pipefail
ROOT=${0:A:h:h}
cd "$ROOT"
XCODE_VER=$(xcodebuild -version | head -1 | awk '{print $2}')
RAW="$ROOT/.fixtures-raw"
OUT="$ROOT/Tests/TraceLensCoreTests/Fixtures/xcode${XCODE_VER}-sim"
TRACE="$RAW/all-pillars.trace"
APP="$ROOT/.build-samples/Build/Products/Release-iphonesimulator/HitchyCart.app"
mkdir -p "$RAW" "$OUT"

if [[ "${1:-}" != "--skip-record" ]]; then
  (cd Samples/HitchyCart && xcodegen generate -q && xcodebuild -project HitchyCart.xcodeproj \
    -scheme HitchyCart -configuration Release -sdk iphonesimulator \
    -destination 'generic/platform=iOS Simulator' -derivedDataPath "$ROOT/.build-samples" build -quiet)
  UDID=$(xcrun simctl create "TraceLens-Fixtures-tmp" com.apple.CoreSimulator.SimDeviceType.iPhone-17-Pro \
    "$(xcrun simctl list runtimes -j | python3 -c 'import json,sys; print([r["identifier"] for r in json.load(sys.stdin)["runtimes"] if r["platform"]=="iOS" and any(d["identifier"].endswith("iPhone-17-Pro") for d in r.get("supportedDeviceTypes",[]))][-1])')")
  trap 'xcrun simctl shutdown $UDID >/dev/null 2>&1 || true; xcrun simctl delete $UDID' EXIT
  xcrun simctl boot "$UDID"; xcrun simctl bootstatus "$UDID" -b >/dev/null
  xcrun simctl install "$UDID" "$APP"
  rm -rf "$TRACE"
  # Hitches is not supported on the simulator. The SwiftUI instrument records no data on the
  # simulator and also strips system-library symbols from the Time Profiler, so both are left out.
  xcrun xctrace record --device "$UDID" --template "Time Profiler" \
    --instrument Hangs --instrument "System Call Trace" --instrument "Swift Tasks" --instrument "Swift Actors" \
    --run-name "Checkout Flow" --time-limit 25s --output "$TRACE" --no-prompt --launch -- "$APP"
fi

X() { xcrun xctrace "$@" 2>&1; }
PROC=$(X list tracks --input "$TRACE" --type Process | grep '^HitchyCart (' | awk 'NR==1')
PID=${${PROC##*\(}%\)}
MAIN=$(X list tracks --input "$TRACE" --type "Process/Thread" | grep "^$PROC/Main Thread" | awk 'NR==1')

# Hang windows as "<start>ns <duration>ns": the longest hang, and the hang with the lowest main-thread CPU.
X show --input "$TRACE" --run 1 --track Hangs --list Hangs --format markdown > "$OUT/hangs-list.md"
WINDOWS=$(python3 - "$OUT/hangs-list.md" <<'PY'
import sys,re
rows=[l.split('|')[1:-1] for l in open(sys.argv[1]) if re.match(r'^\|\d',l)]
def ns(t):
    m,s,ms,us=re.match(r'(\d+):(\d+)\.(\d+)\.(\d+)',t).groups(); return ((int(m)*60+int(s))*1000+int(ms))*1000000+int(us)*1000
def dur(d):
    v,u=d.split(); return int(float(v)*{'ms':1e6,'s':1e9,'µs':1e3}[u])
hs=sorted([(ns(r[0]),dur(r[1])) for r in rows],key=lambda h:-h[1])
for h in hs: print(f"{h[0]}ns {h[1]}ns")
PY
)
X list runs --input "$TRACE" > "$OUT/list-runs.txt"
# Run metadata (duration, target process, device) without the long <data> table list.
X export --input "$TRACE" --toc | sed '/<data>/,/<\/data>/d' > "$OUT/export-toc.xml"
X toc --input "$TRACE" --run 1 --format markdown > "$OUT/toc.md"
X list tracks --input "$TRACE" --run 1 --type Process > "$OUT/list-tracks-process.txt"
X list tracks --input "$TRACE" --run 1 --type "Process/Thread" | grep "^$PROC/" > "$OUT/list-tracks-thread.txt"
X show --input "$TRACE" --run 1 --track "$PROC" --calltree Profile --format markdown \
  --arrange-columns "Library Name|..." --include-source-info --function minimum-sample:2 > "$OUT/calltree-process.md"
# Per-hang windows (longest first): main-thread time profile and system-call profile.
N=0
for W in ${(f)WINDOWS}; do
  N=$((N+1)); HW=(${(s: :)W})
  X show --input "$TRACE" --run 1 --track "$MAIN" --calltree Profile --format markdown \
    --arrange-columns "Library Name|..." --include-source-info \
    --time-start ${HW[1]} --duration ${HW[2]} > "$OUT/calltree-main-hang$N.md"
  X show --input "$TRACE" --run 1 --track "$MAIN" --calltree "Profile: System Calls" --format markdown \
    --arrange-columns "Library Name|..." --include-source-info \
    --time-start ${HW[1]} --duration ${HW[2]} > "$OUT/syscalls-main-hang$N.md"
  X show --input "$TRACE" --run 1 --track "$MAIN" --summary "Summary: System Calls" \
    --time-start ${HW[1]} --duration ${HW[2]} | head -60 > "$OUT/syscalls-summary-main-hang$N.txt"
done
X triage --input "$TRACE" --run 1 --process "$PID" --style hangs --limit none --format markdown > "$OUT/triage-hangs.md"
X show --input "$TRACE" --run 1 --track "$PROC" --summary "Summary: CPU Usage" > "$OUT/process-cpu-summary.txt"
X show --input "$TRACE" --run 1 --track "$MAIN" --summary "Summary: CPU Usage" > "$OUT/main-thread-cpu-summary.txt"
X show --input "$TRACE" --run 1 --track "Swift Tasks" --summary "Summary: Task States" > "$OUT/swift-task-states-summary.txt"
X show --input "$TRACE" --run 1 --track "Swift Tasks" --summary "Summary: Task Lifetime" > "$OUT/swift-task-lifetime-summary.txt"
X show --input "$TRACE" --run 1 --track "Swift Actors" --summary "Summary: Actor Lifetime" > "$OUT/swift-actor-lifetime-summary.txt"
# Binary images (name, UUID, path) referenced by the time profile, used for 3-tier classification.
X export --input "$TRACE" --xpath '/trace-toc/run[@number="1"]/data/table[@schema="time-profile"]' \
  | grep -o '<binary id="[^>]*>' > "$OUT/binary-images.xml"
# Keep the very large Swift Concurrency summaries to their first rows for parser tests.
for f in swift-task-states-summary.txt swift-task-lifetime-summary.txt; do
  head -400 "$OUT/$f" > "$OUT/$f.tmp" && mv "$OUT/$f.tmp" "$OUT/$f"
done
ls -la "$OUT"
