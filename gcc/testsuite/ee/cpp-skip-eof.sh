# A skipped group that the end of the file ends is reported once, also
# when a string goes on to the end.  run.sh runs this in an empty
# directory with $CPP set to the preprocessor.
printf '#if 0\n"\n#endif\n' > string.c
printf '#if 0\nx\n' > group.c
printf '#if 0\n#else' > else.c
for f in string group else; do
  echo "== $f"
  "$CPP" $f.c 2>&1 || echo "exit status $?"
done
