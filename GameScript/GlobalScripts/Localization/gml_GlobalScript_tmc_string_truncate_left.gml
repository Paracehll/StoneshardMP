function tmc_string_truncate_left(arg0, arg1)
{
    var r = arg0;
    var l = string_length(r);
    var dl = arg1;
    return string_copy(r, (1 + l) - dl, dl);
}
