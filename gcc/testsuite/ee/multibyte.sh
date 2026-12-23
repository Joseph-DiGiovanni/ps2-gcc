# The second byte of a Shift-JIS character can be a backslash; it does not
# escape what follows.  run.sh runs this in an empty directory with $CPP
# set to the preprocessor.
printf '"\225\\" /* 1 */ "\225\\\\" /* 2 */ "\n// \225\\\nx\n#if \047\225\\\047\ny\n#endif\n' > main.c
for lang in C-SJIS C; do
  echo "== $lang"
  LANG=$lang "$CPP" main.c 2>&1 || echo "exit status $?"
done
