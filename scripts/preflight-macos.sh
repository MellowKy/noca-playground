#!/usr/bin/env bash
# NOCA Playground — macOS preflight (READ-ONLY: installs nothing, changes nothing)
# Run: bash scripts/preflight-macos.sh
# Share the full output with the group.

echo "=== Machine ==="
uname -m
sw_vers

echo
echo "=== Tools (present or missing) ==="
for t in brew docker colima multipass cosign noca; do
  printf "%-10s " "$t"
  command -v "$t" || echo "not installed"
done

echo
echo "=== Versions (only for tools that exist) ==="
command -v docker >/dev/null && docker --version
command -v colima >/dev/null && colima version
command -v multipass >/dev/null && multipass version
command -v cosign >/dev/null && cosign version 2>/dev/null | head -3
command -v noca >/dev/null && noca version

echo
echo "=== Disk and RAM ==="
df -h / | tail -1
sysctl -n hw.memsize | awk '{printf "RAM: %.0f GB\n", $1/1073741824}'

echo
echo "=== Docker engine check (only if docker exists) ==="
if command -v docker >/dev/null; then
  docker info --format 'Server: {{.Name}} / {{.OSType}}' 2>&1 | head -3
else
  echo "docker not installed — skip"
fi

echo
echo "Preflight done. Nothing was installed or changed."
