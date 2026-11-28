function scr_bs_on_death()
{
    if (!instance_exists(o_bestiary))
        return false;
    
    if (!object_is_ancestor(object_index, o_enemy))
        return false;
    
    if (!variable_instance_exists(id, "is_full_destroy") || !is_full_destroy)
        return false;
    
    if (!variable_instance_exists(id, "unitParamName"))
        return false;
    
    var key = unitParamName;
    var byPlayer = false;
    
    if (variable_instance_exists(id, "last_attacker"))
    {
        var attacker = last_attacker;
        
        if (!is_string(attacker) && !is_undefined(attacker) && !is_array(attacker) && instance_exists(attacker))
            byPlayer = is_player(attacker);
    }
    
    if (!byPlayer && !visible)
        return false;
    
    var skillArr = -1;
    
    if (variable_instance_exists(id, "skill_id_name"))
        skillArr = skill_id_name;
    
    var objName = object_get_name(object_index);
    var done = false;
    
    with (o_bestiary)
        done = scr_bs_mark(key, byPlayer, skillArr, objName);
    
    return done;
}
