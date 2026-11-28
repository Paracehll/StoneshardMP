function scr_potion_set_param()
{
    var _atrdlist = ds_map_find_value(data, "atrdlist");
    var _size = ds_list_size(_atrdlist);
    
    for (var i = 0; i < _size; i++)
    {
        var _script = ds_list_find_value(_atrdlist, i);
        
        if (is_real(_script))
            _script = script_get_name(_script);
        
        var map = scr_text_exeption(global.potion_name, _script);
        
        if (i == 0)
            Arrname[i] = scr_get_part_of_string(map, 0);
        else
            Arrname[i] = scr_get_part_of_string(map, 1);
        
        desc[i] = scr_text_exeption(global.potion_desc, _script);
        text_effect[i][0] = scr_text_exeption(global.potion_effect, _script);
        
        if (string_count("good", _script) != 0)
            text_effect[i][1] = make_colour_rgb(14, 215, 142);
        else
            text_effect[i][1] = make_colour_rgb(158, 27, 49);
    }
    
    var _description = "";
    var count = 0;
    
    for (var i = 0; i < _size; i++)
    {
        _description += (desc[i] + " ");
        var _script = ds_list_find_value(_atrdlist, i);
        
        if (is_real(_script))
            _script = script_get_name(_script);
        
        if (string_count("good", _script) != 0)
            count++;
    }
    
    desc = _description;
    color = 16777215;
    
    if (_size == count)
    {
        quality = ds_list_find_value(global.potion_quality, 1);
        color = make_colour_rgb(14, 215, 142);
    }
    else if (_size >= 2 && count >= (_size / 2))
    {
        quality = ds_list_find_value(global.potion_quality, 2);
    }
    else if (_size == 3 && count == 1)
    {
        quality = ds_list_find_value(global.potion_quality, 3);
    }
    else
    {
        quality = ds_list_find_value(global.potion_quality, 4);
        color = make_colour_rgb(158, 27, 49);
    }
    
    var _space = scr_actionsLogGetSpace();
    
    if (_size == 1)
    {
        if ((global.language == 3 || global.language == 11) || global.language == 10)
            name = Arrname[0] + _space + ds_list_find_value(global.other_hover, 8);
        else
            name = ds_list_find_value(global.other_hover, 8) + _space + Arrname[0];
    }
    else if (global.language == 3 || global.language == 11)
    {
        name = Arrname[1] + _space + Arrname[0] + _space + ds_list_find_value(global.other_hover, 7);
    }
    else if (global.language == 10)
    {
        name = Arrname[0] + _space + Arrname[1] + _space + ds_list_find_value(global.other_hover, 7);
    }
    else if (global.language == 5 || global.language == 7 || global.language == 8)
    {
        name = ds_list_find_value(global.other_hover, 7) + _space + Arrname[0] + _space + Arrname[1];
    }
    else
    {
        name = Arrname[1] + _space + ds_list_find_value(global.other_hover, 7) + _space + Arrname[0];
    }
    
    ds_map_replace(data, "Name", name);
    ds_map_replace(data, "Colour", color);
    is_new = false;
}
