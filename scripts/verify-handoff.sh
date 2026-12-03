#!/usr/bin/env bash
# Run from the repository root after docker build -t beacon:handoff .
set -euo pipefail
image="${1:-beacon:handoff}"
name="beacon-handoff-check-$$"
trap 'docker rm -f "$name" >/dev/null 2>&1 || true' EXIT
docker run -d --name "$name" --read-only --cap-drop ALL \
  --security-opt no-new-privileges --memory 256m --cpus 0.5 \
  -e APP_ENV=acceptance -e RELEASE_SHA=acceptance-sha "$image" >/dev/null
for attempt in {1..20}; do
  if docker exec "$name" node -e 'fetch("http://localhost:3000/health").then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))'; then
    break
  fi
  sleep 1
done
docker exec -i "$name" node --input-type=module <<'JS'
import assert from 'node:assert/strict';
assert.notEqual(process.getuid(), 0);
const root = await fetch('http://localhost:3000/');
assert.equal(root.status, 200);
assert.match(await root.text(), /Release Beacon/);
const health = await fetch('http://localhost:3000/health');
assert.equal(health.status, 200);
assert.equal((await health.json()).status, 'ok');
assert.ok(health.headers.get('x-request-id'));
const info = await (await fetch('http://localhost:3000/api/info')).json();
assert.equal(info.environment, 'acceptance');
assert.equal(info.release, 'acceptance-sha');
assert.equal((await fetch('http://localhost:3000/missing')).status, 404);
let devDependencyFound = false;
try { await import('supertest'); devDependencyFound = true; } catch {}
assert.equal(devDependencyFound, false);
console.log('PASS: non-root, read-only runtime, HTTP contract, metadata, production dependencies');
JS
docker stop --time 15 "$name" >/dev/null
test "$(docker inspect --format '{{.State.ExitCode}}' "$name")" = 0
docker logs "$name"
echo 'PASS: SIGTERM exits cleanly'

# An isolated copy proves a failing test cannot ship through the final target.
context=$(mktemp -d)
trap 'docker rm -f "$name" >/dev/null 2>&1 || true; rm -rf -- "$context"' EXIT
cp Dockerfile .dockerignore package.json package-lock.json "$context/"
cp -R src public test "$context/"
cat > "$context/test/intentional-failure.test.js" <<'JS'
import test from 'node:test';
test('deliberate build-gate failure', () => { throw new Error('EXPECTED_HANDOFF_FAILURE'); });
JS
if docker build "$context" > "$context/build.log" 2>&1; then
  echo 'FAIL: image built despite failing test' >&2
  exit 1
fi
grep -q EXPECTED_HANDOFF_FAILURE "$context/build.log"
echo 'PASS: an intentionally failing test blocks the final image'
