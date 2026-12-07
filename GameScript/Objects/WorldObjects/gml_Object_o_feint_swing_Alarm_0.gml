if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6082, owner);
    var _hit;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        _hit = scr_skill_attack("2hsword");
    }
    
    if (_hit && owner.is_deal_damage)
    {
        var _move_resist = -(owner.STR + owner.PRC);
        var _bleed_resist = -(owner.AGL + owner.PRC);
        
        with (target)
        {
            if (scr_instance_exists_in_list(5917))
            {
                _move_resist *= 2;
                _bleed_resist *= 2;
            }
            
            scr_temp_effect_update(other.object_index, id, "Knockback_Resistance", _move_resist, 4);
            scr_temp_effect_update(other.object_index, id, "Bleeding_Resistance", _bleed_resist, 4);
        }
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
