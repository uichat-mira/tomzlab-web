#!/usr/bin/env bash
# Assemble pinned Folio UI/list package only. This consumer owns JSON subscriptions.
set -euo pipefail
src="${1:?Expected checked-out Folio source path}"
destination="${2:?Expected package output directory}"
folio_sha='aa83c3ee400024495dd9075c6e64115739a2b95a'
test "$(git -C "$src" rev-parse HEAD)" = "$folio_sha"
(
  cd "$src"
  npm ci --no-audit --no-fund
  npm run build -w @uichat-mira/folio
  npm pack --workspace @uichat-mira/folio --pack-destination "$destination"
)
