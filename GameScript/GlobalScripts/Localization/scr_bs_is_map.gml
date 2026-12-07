function scr_bs_is_map(arg0)
{
    var m = arg0;
    return is_real(m) && m >= 0 && ds_exists(m, ds_type_map);
}
