#!/usr/bin/env bash
set -euo pipefail
printf '# inbox\n\nA tiny tool to recieve and sort mail.\n' > README.md
git init -q -b main && git add -A && git -c user.name=eval -c user.email=eval@example.com commit -q -m init
