function scr_he_dir(arg0, arg1, arg2)
{
    gml_Script_scr_he_init();
    var _k = arg0 + "|" + arg1;
    var _s = "";
    
    if (is_numeric(arg2) && arg2 > 0)
        _s = "|+";
    else if (is_numeric(arg2) && arg2 < 0)
        _s = "|-";
    
    var _d = ds_map_find_value(global.he_dir, _k + _s);
    
    if (is_undefined(_d))
        _d = ds_map_find_value(global.he_dir, _k);
    
    if (is_undefined(_d))
        _d = ds_map_find_value(global.he_dir, arg0 + "|*");
    
    if (is_undefined(_d))
        return "";
    
    return _d;
}
