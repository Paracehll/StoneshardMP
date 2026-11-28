function scr_he_key(arg0, arg1)
{
    var _b = arg0;
    
    if (!instance_exists(_b))
        return "";
    
    if (!object_is_ancestor(_b.object_index, o_invisible_buff))
        return "";
    
    if (!_b.have_duration || _b.duration <= 0)
        return "";
    
    var _k = gml_Script_scr_he_key_name(_b);
    gml_Script_scr_he_init();
    
    if (_k == "" || !ds_map_exists(global.he_icon, _k))
        return "";
    
    if (ds_map_exists(global.he_dish, _k) && !gml_Script_scr_he_food_on())
        return "";
    
    if (arg1 && gml_Script_scr_he_foreign(_b))
        return "";
    
    return _k;
}
