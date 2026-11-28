function scr_he_label(arg0, arg1)
{
    arg0.he_stack = arg1;
    gml_Script_scr_he_init();
    var _dish = ds_map_find_value(global.he_dish, gml_Script_scr_he_key_name(arg0));
    
    if (!is_undefined(_dish))
    {
        arg0.name = scr_consum_get_name(_dish);
        exit;
    }
    
    var _src = gml_Script_scr_he_skill_src(arg0);
    
    if (_src == -4)
        exit;
    
    var _title = _src.name;
    
    if (is_string(_title) && _title != "" && _title != "N/A")
        arg0.name = _title;
}
