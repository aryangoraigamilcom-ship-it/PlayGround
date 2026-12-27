#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
printf '{"project":"PlayGround","directory":"%s"}\n' "$PWD" > deployment-output.json
exec python3 -m http.server "${PORT:-3002}" --bind 0.0.0.0
