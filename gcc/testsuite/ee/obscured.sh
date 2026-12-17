# Obscured headers.  run.sh runs this in an empty directory with $CPP set
# to the preprocessor and compares what it writes with the expected
# output.  od shows the obscured header itself.
mkdir -p inc/obscured inc/other inc/obscured~
cat > inc/h.h <<'EOF'
/* A header.  */
#define TWICE(x) ((x) + (x))
int in_header;
EOF
cat > main.c <<'EOF'
int before;
#include "h.h"
int in_main = TWICE (4);
EOF

show ()
{
  echo "== $*"
  "$CPP" -lang-c "$@" -Iinc main.c 2> errors || echo "exit status $?"
  cat errors
}

show -fgenobscured
od -An -tx1 inc/obscured/h.h
show -fgenobscured=other:key=abc
od -An -tx1 inc/other/h.h

# The header itself changes, but the obscured ones have its time.
sed 's/in_header/in_changed_header/' inc/h.h > new.h
mv new.h inc/h.h
touch -r inc/h.h inc/obscured/h.h inc/other/h.h
show
show -fuseobscured
# The text of a header with another key is not shown.
show -fuseobscured=other
show -fuseobscured=other:key=x:key=abc
show -fuseobscured=other:key=abc -fuseobscured=other

# An obscured header can take the place of the header; then a readable
# copy is made.
cp inc/other/h.h inc/h.h
touch -t 200001010000 inc/h.h
show
show -fuseobscured=obscured:key=abc
cat inc/obscured~/h.h

# A version that is not known.
printf '\0\013\005\014\0\007\016\0000999\0' > inc/h.h
show | od -An -c

# The hash of this key is zero, but the text is scrambled all the same.
mkdir -p zero/obscured
echo 'int zero;' > zero/h.h
echo '#include "h.h"' > main.c
"$CPP" -lang-c -fgenobscured=obscured:key=aad -Izero main.c
od -An -tx1 zero/obscured/h.h

# The option can go without `=', and one without a directory takes that
# of the other.
cat > main.c <<'EOF'
#include "h.h"
EOF
echo 'int in_header;' > inc/h.h
rm -rf inc/other/h.h inc/obscured/h.h
show -fgenobscured:key=k1 -fuseobscured=other
od -An -tx1 inc/other/h.h
# The directory of the readable copy is that of the obscured headers.
mkdir inc/other~
cp inc/other/h.h inc/h.h
touch -t 200001010000 inc/h.h
show -fgenobscured=other -fuseobscured=obscured:key=k1
cat inc/other~/h.h
