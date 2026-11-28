if (!instance_exists(owner))
    exit;

if (target.object_index != o_skill_aoe_zone)
{
    var _hit;
    
    with (owner)
        _hit = scr_skill_attack("any");
    
    if (_hit && instance_exists(target))
    {
        with (owner)
        {
            repeat (3)
                scr_map_kd_decrease();
        }
        
        scr_skill_create_impact(target.x, target.y);
        
        if (scr_chance_value(99 - target.Knockback_Resistance))
            scr_effect_create(5930, 3, target, owner);
    }
}
