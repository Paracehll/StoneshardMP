function scr_characterBioTextGetHeight(arg0, arg1, arg2, arg3, arg4 = 1)
{
    return arg0 + scr_stringGetHeightExt(arg1, arg2, global.f_dmg, 0.5 * arg4) + arg3 + (2 * arg4);
}
