/* A character constant in #if has at most eight characters.  */
#if 'abcdefgh'
int eight;
#endif
#if 'abcdefghi'
int nine;
#endif
