function scr_he_decorate(arg0, arg1, arg2)
{
    if (gml_Script_scr_he_mode() == 2)
        return false;
    
    var _n = gml_Script_scr_he_group(arg0, arg1, arg2);
    
    if (_n <= 0)
        return false;
    
    var _spr = ds_map_find_value(global.he_icon, gml_Script_scr_he_key(arg0, arg2));
    
    if (!sprite_exists(_spr))
        return false;
    
    gml_Script_scr_he_label(arg0, _n);
    
    with (arg0)
    {
        sprite_index = _spr;
        image_index = 0;
        image_speed = 0;
    }
    
    return true;
}
