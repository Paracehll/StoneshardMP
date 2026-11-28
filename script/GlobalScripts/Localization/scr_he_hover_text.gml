function scr_he_hover_text()
{
    if (gml_Script_scr_he_mode() == 2)
        exit;
    
    var _k = gml_Script_scr_he_key(id, false);
    
    if (_k == "")
        exit;
    
    var _dish = ds_map_find_value(global.he_dish, _k);
    
    if (!is_undefined(_dish))
    {
        _type = ds_map_find_value_ext(global.consum_type, "dish", ds_map_find_value_ext(global.consum_type, "food", ""));
        
        if (is_string(_type) && _type != "")
            type = string_upper(string_char_at(_type, 1)) + string_delete(_type, 1, 1);
        
        var _desc = ds_map_find_value_ext(global.consum_desc, _dish, "");
        
        if (is_string(_desc) && _desc != "" && _desc != "N/A")
            desc = _desc;
        
        exit;
    }
    
    var _src = gml_Script_scr_he_skill_src(id);
    
    if (_src == -4)
        exit;
    
    var _skillName = object_get_name(ds_map_find_value(global.he_skill, _k));
    var _lang = "|" + string(global.language);
    var _picks = ds_map_find_value(global.he_desc, _k + _lang);
    
    if (is_undefined(_picks))
        _picks = ds_map_find_value(global.he_desc, _k);
    
    if (is_undefined(_picks))
        _picks = ds_map_find_value(global.he_desc, _skillName + _lang);
    
    if (is_undefined(_picks))
        _picks = ds_map_find_value(global.he_desc, _skillName);
    
    if (is_undefined(_picks))
        _picks = "";
    
    var _type = "";
    var _col = type_col;
    var _text = "";
    
    with (_src)
    {
        if (object_is_ancestor(object_index, o_skill_passive))
        {
            _type = ds_list_find_value(global.skill_category, 2);
            _col = make_color_rgb(163, 183, 25);
        }
        else
        {
            _type = ds_list_find_value(global.skill_category, 1);
            var _typeList = scr_get_value_Dmap(skill, "Category");
            
            if (is_numeric(_typeList) && _typeList != 0 && ds_exists(_typeList, ds_type_list) && ds_list_size(_typeList) > 0)
            {
                var _space = scr_actionsLogGetSpace();
                var _typeListSize = ds_list_size(_typeList);
                _type = "";
                
                for (var _i = 0; _i < _typeListSize; _i++)
                {
                    var _cat = ds_list_find_value(_typeList, _i);
                    _type += ds_map_find_value_ext(global.skill_subtype, _cat, "subtype[" + string(_cat) + "]");
                    
                    if ((_i + 1) != _typeListSize)
                        _type += (_space + "/" + _space);
                }
            }
            
            _col = make_colour_rgb(14, 215, 142);
        }
        
        if (_picks != "")
        {
            if (!object_is_ancestor(object_index, o_skill_passive) && instance_exists(owner))
                event_user(7);
            
            _text = gml_Script_scr_he_pick_paragraphs(scr_parse_atr_text(text_map, desc), _picks);
        }
    }
    
    if (is_string(_type) && _type != "")
    {
        type = _type;
        type_col = _col;
    }
    
    if (_text != "")
        mid_text = _text;
}
