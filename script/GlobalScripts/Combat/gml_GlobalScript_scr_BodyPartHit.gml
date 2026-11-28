function scr_BodyPartHit(arg0, arg1, arg2, arg3 = 0, arg4 = true)
{
    if (!instance_exists(arg0) || !object_is_ancestor(arg0.object_index, o_unit) || arg2 == "")
        return 0;
    
    var _slot = arg2;
    var _final_damage = (1 + (Bodypart_Damage / 100)) * power((arg1 / arg0.max_hp) * 100, 1.05);
    var _is_injury = scr_injuryChange(arg0, arg2, -_final_damage);
    var _resist = scr_get_body_resistance(arg0, _slot);
    
    if (is_player(arg0))
    {
        var _item = scr_get_body_slot(_slot);
        
        if (arg4 && _item != -4)
            scr_duration_decrese(arg0.duration_damage * 0.1, _item, id);
    }
    else
    {
        with (arg0)
            scr_enemyArmorDurabilityLoss(duration_damage, other.id);
    }
    
    if (_is_injury)
        scr_skill_call_passive(6444);
    
    var _condition = ds_map_find_value(arg0.Body_Parts_map, arg2);
    
    if (_condition < 50 && arg1)
    {
        if (scr_chance_value(power((arg1 / arg0.max_hp) * (50 - _condition), 1.8) - _resist))
            scr_bleedChange(arg0, arg2, irandom_range(5, 7), _resist, id);
    }
    
    scr_bodyPartsConditionChange(arg0);
    
    with (arg0)
        stats_is_change = true;
    
    return _slot;
}
