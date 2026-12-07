function scr_Curse()
{
    var _curse_eff = tag_get_asset_ids("curse_eff", 6);
    var _is_generate = false;
    var _metatype = ds_map_find_value(data, "Metatype");
    
    if (slot == "Ring" || slot == "Amulet")
        _metatype = "Jewelry";
    
    var _count_break = 100;
    var _eff;
    
    while (!_is_generate)
    {
        _eff = _curse_eff[irandom(array_length(_curse_eff) - 1)];
        var _eff_type = asset_get_tags(_eff, 6);
        
        for (var i = 0; i < array_length(_eff_type); i++)
        {
            if (_eff_type[i] == _metatype)
            {
                _is_generate = true;
                break;
            }
        }
        
        _count_break--;
        
        if (!_count_break)
            break;
    }
    
    var _key = script_get_name(_eff);
    ds_list_add(curse_list, _key);
    ds_list_add(curse_list, _eff);
    
    if (instance_exists(o_player))
    {
        script_execute(_eff);
        scr_atr_calc(5376);
    }
}
