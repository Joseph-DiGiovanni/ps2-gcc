# A directory cannot be included.  run.sh runs this in an empty directory
# with $CPP set to the preprocessor.
mkdir dir
printf '#include "dir"\nint after;\n' > main.c
"$CPP" main.c 2>&1 || echo "exit status $?"
"$CPP" -include dir main.c 2>&1 || echo "exit status $?"
