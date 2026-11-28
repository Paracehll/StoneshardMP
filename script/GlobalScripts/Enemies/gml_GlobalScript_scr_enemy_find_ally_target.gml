function scr_enemy_find_ally_target(arg0 = false, arg1 = true, arg2 = VSN, arg3 = false, arg4 = true, arg5 = false)
{
    var _target = -4;
    var _target_array = [];
    var _id = id;
    
    with (o_enemy)
    {
        if (id == _id)
            continue;
        
        if (isFakeMob)
            continue;
        
        if (!ai_is_on)
            continue;
        
        if (arg3)
        {
            if (object_is_ancestor(object_index, o_bandit_dog_parent))
                continue;
        }
        
        if (!arg4)
        {
            if (typeID == "Tech")
                continue;
        }
        
        if (object_is_ancestor(object_index, o_Hive))
            continue;
        
        if (faction_key != _id.faction_key)
            continue;
        
        if (scr_tile_distance(id, _id) > arg2)
            continue;
        
        if (arg5)
        {
            if (!scr_enemy_vision_check(id, _id))
                continue;
        }
        
        if (scr_array_get_index(_id.combat_array, subfaction_key) != -1)
            continue;
        
        if (arg0)
        {
            array_push(_target_array, id);
            _target = id;
        }
        else
        {
            _target = id;
            break;
        }
    }
    
    if (arg1)
    {
        if (_target == -4)
            _target = id;
        
        with (o_enemy)
        {
            if (id != _id && skill_target == _target)
            {
                _target = -4;
                break;
            }
        }
        
        skill_target = _target;
    }
    
    if (arg0)
        return _target_array;
    else
        return _target;
}
