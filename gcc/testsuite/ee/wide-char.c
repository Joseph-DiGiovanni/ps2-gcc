/* FLAGS: -O2 -G0 -pedantic */
/* A wide character is one byte with its sign.  */
int a = L'\351', b = L'a';
__typeof__ (L'a') c[] = L"a\351b";
