function scr_stringHashSave(arg0, arg1)
{
    return arg0 + md5_string_utf8(arg0 + arg1);
}
