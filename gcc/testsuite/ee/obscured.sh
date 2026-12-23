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
#include "h.h"
int in_main = TWICE (4);
EOF

show ()
{
  echo "== $*"
  "$CPP" "$@" -Iinc main.c 2>&1 || echo "exit status $?"
}

show -fgenobscured
od -An -tx1 inc/obscured/h.h
show -fgenobscured=other:key=abc
od -An -tx1 inc/other/h.h

# The header itself changes, but the obscured one is not older.
sed 's/in_header/in_changed_header/' inc/h.h > new.h
mv new.h inc/h.h
touch inc/obscured/h.h inc/other/h.h
show
show -fuseobscured
cat inc/obscured~/h.h
# The text of a header with another key is not shown.
show -fuseobscured=other
show -fuseobscured=other:key=x:key=abc

# An obscured header can take the place of the header.
mv inc/other/h.h inc/h.h
show
show -fuseobscured=other:key=abc

# Files that cannot be read.
head -c 20 inc/h.h > short.h
printf '\0\013\005\014\0\007\016\0000200\0' > old.h
printf '\0\013\005\014\0\007\016\0000999\0' > new.h
for h in short old new; do
  echo "#include \"$h.h\"" > main.c
  show
done

# The text after a header that cannot be read stays hidden, but that of a
# hidden header shows.
echo 'int in_header;' > h.h
mkdir obscured
echo '#include "h.h"' > main.c
show -fgenobscured=obscured:key=k1
cp obscured/h.h h.h
printf 'int before;\n#include "h.h"\nint between;\n#include "old.h"\nint after;\n#include "h.h"\nint last;\n' > main.c
show
show -M -include old.h
