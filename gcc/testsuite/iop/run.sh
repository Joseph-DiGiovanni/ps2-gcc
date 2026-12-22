#!/bin/sh
# Regression tests of the mipsel-scei-elfl compiler.
#
# Usage: gcc/testsuite/iop/run.sh [--update] PREFIX
#        make check-iop (in the gcc directory of the build)
#
# PREFIX is where `make install' put the compiler: build it for an i686
# Linux host, and install it:
#
#   contrib/gcc_update --touch
#   mkdir build && cd build
#   CC="gcc -m32" ../gcc/configure --host=i686-pc-linux-gnu \
#     --target=mipsel-scei-elfl --prefix=PREFIX
#   make && make install
#
# Every *.c file of this directory is preprocessed with
# PREFIX/lib/gcc-lib/mipsel-scei-elfl/2.8.1/cpp and compiled with the cc1
# there; the assembly (NAME.s) and the messages of both (NAME.err, kept
# only when not empty) are compared with the expected ones in the
# directory `expected' next to this script.  A test whose first line is
# `/* FLAGS: ... */' is compiled with those flags instead of -O2 -G0.
# With -g the stab that names the working directory is compared as
# `DIR/'.
#
# --update writes the expected output instead of comparing it.  The
# exit status is 1 if a test failed.
set -e
UPDATE=
if [ "$1" = --update ]; then
  UPDATE=1
  shift
fi
if [ $# -ne 1 ]; then
  echo "usage: $0 [--update] PREFIX" >&2
  exit 2
fi
PREFIX=$(cd "$1" && pwd)
TESTS=$(cd "$(dirname "$0")" && pwd)
LIB=$PREFIX/lib/gcc-lib/mipsel-scei-elfl/2.8.1
EXPECTED=$TESTS/expected
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

pass=0
fail=0
[ -z "$UPDATE" ] || mkdir -p "$EXPECTED"
for src in "$TESTS"/*.c; do
  name=${src##*/}
  base=${name%.c}
  line=$(head -n 1 "$src")
  case $line in
    *FLAGS:*) flags=${line#*FLAGS:} flags=${flags%\*/} ;;
    *) flags="-O2 -G0" ;;
  esac

  rm -f "$WORK/$base.i" "$WORK/$base.s"
  status=0
  (cd "$TESTS" && "$LIB/cpp" -D__GNUC__=2 -D__GNUC_MINOR__=8 "$name" \
    "$WORK/$base.i" 2> "$WORK/$base.err") || status=$?
  if [ "$status" = 0 ]; then
    (cd "$WORK" && "$LIB/cc1" -quiet $flags "$base.i" -o "$base.s" \
      2>> "$base.err") || status=$?
  fi
  [ "$status" = 0 ] || echo "exit status $status" >> "$WORK/$base.err"
  [ -f "$WORK/$base.s" ] || : > "$WORK/$base.s"
  sed 's|^\.stabs "[^"]*/",100,|.stabs "DIR/",100,|' "$WORK/$base.s" \
    > "$WORK/$base.s.tmp"
  mv "$WORK/$base.s.tmp" "$WORK/$base.s"
  [ -s "$WORK/$base.err" ] || rm -f "$WORK/$base.err"
  rm -f "$WORK/$base.i"

  if [ -n "$UPDATE" ]; then
    rm -f "$EXPECTED/$base".*
    cp "$WORK/$base".* "$EXPECTED/"
    continue
  fi
  ok=1
  for f in "$WORK/$base".* "$EXPECTED/$base".*; do
    f=${f##*/}
    cmp -s "$WORK/$f" "$EXPECTED/$f" 2> /dev/null || ok=
  done
  if [ -n "$ok" ]; then
    pass=$((pass + 1))
  else
    echo "FAIL: $name"
    fail=$((fail + 1))
  fi
done
[ -n "$UPDATE" ] && exit 0
echo "$pass passed, $fail failed"
[ "$fail" = 0 ]
