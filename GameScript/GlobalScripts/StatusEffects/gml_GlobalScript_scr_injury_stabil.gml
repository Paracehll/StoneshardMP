function scr_injury_stabil(arg0 = 5376, arg1 = id, arg2 = 30, arg3 = "")
{
    if (variable_instance_exists(id, "heal"))
        arg2 = heal;
    
    if (variable_instance_exists(id, "interact_id"))
        arg1 = interact_id;
    
    if (variable_instance_exists(arg1, "keyMap"))
        arg3 = arg1.keyMap;
    
    var _condition = ds_map_find_value(arg0.Body_Parts_map, arg3);
    
    if (_condition >= 0 && _condition < 100)
    {
        ds_map_replace(arg0.Body_Parts_map, arg3, min(100, _condition + arg2));
        
        for (var i = 1; i <= 3; i++)
        {
            var _injury_index = __asset_get_index("o_db_inj_" + arg3 + string(i));
            var _injury = scr_instance_exists_in_list(_injury_index, arg0.buffs);
            
            if (_injury)
            {
                with (_injury)
                    scr_inst_change_buffs(__asset_get_index(object_get_name(object_index) + "_stabil"));
                
                return true;
            }
        }
    }
    
    return false;
}
