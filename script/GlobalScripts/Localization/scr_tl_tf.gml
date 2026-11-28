function scr_tl_tf(arg0, arg1, arg2, arg3)
{
    var _s = scr_tl_t(arg0);
    _s = string_replace_all(_s, "{0}", string(arg1));
    _s = string_replace_all(_s, "{1}", string(arg2));
    _s = string_replace_all(_s, "{2}", string(arg3));
    return _s;
}
