function tmc_string_pad_left(arg0, arg1, arg2)
{
    var r = tmc_string_truncate_left(arg0, arg1);
    var l = string_length(r);
    var dl = arg1;
    var pad = string_repeat(arg2, dl - l);
    return pad + r;
}
