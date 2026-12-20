#!/bin/sh
# Fails if Go emits a fused multiply-add anywhere in Centrix on arm64, ppc64le, s390x,
# riscv64 or loong64 (the architectures where the compiler fuses a*b+c).
# Fusing changes the last bits of a result, so the same input could give different
# output on different CPUs. Every product that feeds an addition or subtraction must
# be rounded explicitly: sum += float64(a * b).
set -e
cd "$(dirname "$0")/.."
bad=0
for arch in arm64 ppc64le s390x riscv64 loong64; do
  for pkg in core field registry; do
    out=$(GOARCH=$arch go build -gcflags='-S' "./$pkg" 2>&1 | awk '
      / STEXT/ { fn = $1 }
      /FMADD|FMSUB|FNMADD|FNMSUB|FMADDD|FMSUBD|FNMADDD|FNMSUBD|MADDLD|MSUBLD|FMADDS|FMSUBS/ { c[fn]++ }
      END { for (f in c) print f " -> " c[f] }' | grep -v "_test" || true)
    if [ -n "$out" ]; then echo "$arch/$pkg: fused multiply-add emitted in:"; echo "$out"; bad=1; fi
  done
done
[ "$bad" = 0 ] && echo "ok: no fused multiply-add on arm64, ppc64le, s390x, riscv64, loong64"
exit $bad
