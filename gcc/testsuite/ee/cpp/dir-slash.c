/* ARGS: -nostdinc -I../ -I..\ -isystem ../ -idirafter ../ */
/* A directory whose name ends in a slash is not found.  */
#ifndef ONCE
#define ONCE
#include <cpp-dir-slash/dir-slash.c>
#else
found
#endif
