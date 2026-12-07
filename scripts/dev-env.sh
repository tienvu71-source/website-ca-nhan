#!/usr/bin/env bash
# Khởi động và kiểm tra môi trường dev: git, node, python, docker, agent SDK.
set -u
ok()   { printf '  [OK]   %s\n' "$1"; }
fail() { printf '  [FAIL] %s\n' "$1"; FAILED=1; }
FAILED=0

if ! docker info >/dev/null 2>&1; then
  if [ "$(id -u)" = 0 ]; then
    (nohup dockerd >/tmp/dockerd.log 2>&1 &)
    for _ in $(seq 1 20); do docker info >/dev/null 2>&1 && break; sleep 1; done
  fi
fi

echo "Kiểm tra môi trường:"
git --version >/dev/null 2>&1 && ok "$(git --version)" || fail "git"
node --version >/dev/null 2>&1 && ok "node $(node --version), npm $(npm --version)" || fail "node"
python3 --version >/dev/null 2>&1 && ok "$(python3 --version), uv $(uv --version 2>/dev/null | cut -d' ' -f2)" || fail "python3"
docker info >/dev/null 2>&1 && ok "docker $(docker --version | cut -d' ' -f3 | tr -d ,) (daemon chạy)" || fail "docker daemon (xem /tmp/dockerd.log)"
python3 -c "import claude_agent_sdk" 2>/dev/null && ok "claude-agent-sdk (Python)" || fail "claude-agent-sdk (Python): pip install claude-agent-sdk"
exit $FAILED
