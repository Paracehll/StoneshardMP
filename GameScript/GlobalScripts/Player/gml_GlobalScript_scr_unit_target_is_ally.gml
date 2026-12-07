function scr_unit_target_is_ally(arg0, arg1)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return false;
    
    if (arg1.id == arg0.id)
        return false;
    
    if (!object_is_ancestor(arg0.object_index, o_unit) || !object_is_ancestor(arg1.object_index, o_unit))
        return false;
    
    if (scr_instance_exists_in_list(3362))
        return arg0.owner == arg1;
    
    if (arg0.isFakeMob || arg1.isFakeMob)
        return false;
    
    if (scr_array_get_index(arg1.combat_array, arg0.subfaction_key) != -1)
        return false;
    
    return arg0.faction_key == arg1.faction_key;
}

function scr_unit_target_is_enemy(arg0, arg1)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return false;
    
    if (arg1.id == arg0.id)
        return false;
    
    if (!object_is_ancestor(arg0.object_index, o_unit) || !object_is_ancestor(arg1.object_index, o_unit))
        return false;
    
    if (arg0.isFakeMob || arg1.isFakeMob)
        return false;
    
    if (scr_array_get_index(arg1.combat_array, arg0.subfaction_key) != -1)
        return true;
    
    if (scr_array_get_index(arg1.threat_array, arg0.subfaction_key) != -1)
        return true;
    
    return false;
}
