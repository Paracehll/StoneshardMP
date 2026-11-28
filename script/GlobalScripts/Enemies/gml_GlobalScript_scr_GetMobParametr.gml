function scr_GetMobParametr(arg0, arg1 = undefined)
{
    if (__is_undefined(arg1))
        arg1 = mobIndex;
    
    return scr_GetMobParametrExt(arg0, arg1);
}
