/* FLAGS: -O2 -mno-handle-ee-div-pipeline-bug */
/* No nops before a division. */
float f (float a, float b) { return a / b; }
