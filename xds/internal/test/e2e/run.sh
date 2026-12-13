#!/bin/bash

# Seal: fail on a build error instead of silently skipping every test, and
# build the binaries from the interop/xds module (a separate go.mod) so the
# build resolves; `go test -v` prints each test's result. The binaries are
# removed on exit so the tree stays clean for later git-status checks.
set -e
cd "$(dirname "$0")"
trap 'rm -rf binaries' EXIT
mkdir -p binaries
(cd ../../../../interop/xds && go build -o ../../xds/internal/test/e2e/binaries/client ./client/)
(cd ../../../../interop/xds && go build -o ../../xds/internal/test/e2e/binaries/server ./server/)
go test -v .
