/* Characters above 127 are signed.  */
__WCHAR_TYPE__ *t = L"\xc4x\xe4";
int c = '\377', d = 'Ä', e = L'Ä';
#if 'Ä' < 0
int neg;
#endif
