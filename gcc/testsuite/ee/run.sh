#!/bin/sh
# Regression tests of the ee compilers of 2.96-ee-001003-1.
#
# Usage: gcc/testsuite/ee/run.sh [--update] PREFIX
#        make check-ee (in the gcc directory of the build)
#
# PREFIX is where `make install' put the compilers: build them for an
# i686 Linux host from a build directory in the source tree, and install
# them:
#
#   contrib/gcc_update --touch
#   mkdir build && cd build
#   CC="gcc -m32" ../configure --host=i686-pc-linux-gnu --target=ee \
#     --prefix=PREFIX
#   make && make install
#
# Every *.c and *.cc file of this directory is compiled with the cc1 or
# cc1plus of PREFIX/lib/gcc-lib/ee/2.96-ee-001003-1; the assembly
# (NAME.s) and the messages (NAME.err, kept only when not empty) are
# compared with the expected ones in the directory `expected' next to
# this script.  A test whose first line is `/* FLAGS: ... */' or
# `// FLAGS: ...' is compiled with those flags instead of -O2.  With -g
# the stab that names the working directory is compared as `DIR/'.
#
# Every *.sh file but this one is run in an empty directory with CPP set
# to the cpp0 of PREFIX; its output is NAME.out.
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
LIB=$PREFIX/lib/gcc-lib/ee/2.96-ee-001003-1
EXPECTED=$TESTS/expected
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

pass=0
fail=0
[ -z "$UPDATE" ] || mkdir -p "$EXPECTED"
for src in "$TESTS"/*.c "$TESTS"/*.cc "$TESTS"/*.sh; do
  name=${src##*/}
  base=${name%.*}
  [ "$name" != run.sh ] || continue
  case $name in
    *.cc) cc1=cc1plus lang=c++ ;;
    *) cc1=cc1 lang=c ;;
  esac
  line=$(head -n 1 "$src")
  case $line in
    *FLAGS:*) flags=${line#*FLAGS:} flags=${flags%\*/} ;;
    *) flags=-O2 ;;
  esac

  rm -f "$WORK/$base.s" "$WORK/$base.err"
  status=0
  case $name in
  *.sh)
    mkdir "$WORK/dir"
    (cd "$WORK/dir" && CPP=$LIB/cpp0 LC_ALL=C sh "$src") > "$WORK/$base.out" 2>&1
    rm -rf "$WORK/dir"
    ;;
  *)
    (cd "$TESTS" && "$LIB/$cc1" -lang-$lang -quiet $flags "$name" \
       -o "$WORK/$base.s" 2> "$WORK/$base.err") || status=$?
    [ "$status" = 0 ] || echo "exit status $status" >> "$WORK/$base.err"
    [ -f "$WORK/$base.s" ] || : > "$WORK/$base.s"
    sed 's|^\.stabs "[^"]*/",100,|.stabs "DIR/",100,|' "$WORK/$base.s" \
      > "$WORK/$base.s.tmp"
    mv "$WORK/$base.s.tmp" "$WORK/$base.s"
    [ -s "$WORK/$base.err" ] || rm -f "$WORK/$base.err"
    ;;
  esac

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
