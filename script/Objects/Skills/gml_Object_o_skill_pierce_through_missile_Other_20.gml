event_inherited();
var _can_interract = scr_skill_can_interact();

if (_can_interract)
{
    target = scr_attack_tile(5376, false);
    
    with (target)
    {
        if (object_index == o_attacked_target)
            alarm[0] = -1;
    }
    
    array_push(target_array, target);
    var _id = id;
    
    if (instance_exists(target) && (!object_is_ancestor(target.object_index, o_enemy) || !target.Unbreakable))
    {
        with (target)
        {
            if (object_is_ancestor(object_index, o_unit) || object_index == o_attacked_target)
                array_push(_id.mark_array, scr_onUnitEffectCreate(id, 1888, -152, 0, 0, true));
        }
        
        use_count--;
        
        if (scr_crossbow_is_armed())
            use_count = 0;
        
        if (use_count == 0)
            scr_skill_prepare_to_use(_can_interract);
    }
}
else
{
    scr_skill_denied();
}
