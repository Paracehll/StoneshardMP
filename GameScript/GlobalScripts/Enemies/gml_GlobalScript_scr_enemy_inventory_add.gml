function scr_enemy_inventory_add(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_enemy_inventory_add"))
    {
        if (global.__smh_scr_enemy_inventory_add)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_enemy_inventory_add", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = 1;
    
    if (instance_exists(arg0) && object_is_ancestor(arg0.object_index, o_enemy))
    {
        with (arg0)
        {
            var _currentItemCount = ds_map_find_value(unitInventory, arg1);
            
            if (!__is_undefined(_currentItemCount))
                ds_map_replace(unitInventory, arg1, _currentItemCount + arg2);
            else
                ds_map_add(unitInventory, arg1, arg2);
        }
    }
    else
    {
        __show_debug_message("scr_enemy_inventory_add WRONG TYPE");
    }
}
