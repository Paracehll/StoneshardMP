function scr_enemy_target_priority_add(arg0, arg1, arg2 = true)
{
    if (instance_exists(arg0))
    {
        var _key = string(arg0.id);
        
        if (!ds_map_exists(Received_Damage_Priority, _key))
            ds_map_set(Received_Damage_Priority, _key, arg1);
        else if (arg2)
            ds_map_set(Received_Damage_Priority, _key, ds_map_find_value(Received_Damage_Priority, _key) + arg1);
        else
            ds_map_set(Received_Damage_Priority, _key, arg1);
    }
}

function scr_enemy_target_damage_priority_get(arg0, arg1 = 0)
{
    if (instance_exists(arg0))
    {
        var _key = string(arg0.id);
        
        if (ds_map_exists(Received_Damage_Priority, _key))
            return ds_map_find_value(Received_Damage_Priority, _key);
    }
    
    return arg1;
}
