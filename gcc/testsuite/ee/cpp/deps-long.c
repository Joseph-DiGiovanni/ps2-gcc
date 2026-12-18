/* The list of dependencies continues over several lines.
   ARGS: -M */
#ifndef DEPTH
#define DEPTH 1
#include "./deps-long.c"
#elif DEPTH == 1
#undef DEPTH
#define DEPTH 2
#include "././deps-long.c"
#elif DEPTH == 2
#undef DEPTH
#define DEPTH 3
#include "./././././././deps-long.c"
#elif DEPTH == 3
#undef DEPTH
#define DEPTH 4
#include "./././././././././././././././././././deps-long.c"
#elif DEPTH == 4
#undef DEPTH
#define DEPTH 5
#include "././././././././././././././././././././deps-long.c"
#endif
