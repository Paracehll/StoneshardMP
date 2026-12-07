event_inherited();

if (!is_created && instance_exists(owner))
{
    is_created = true;
    
    if (!target)
        target = scr_tile_get_instance(xx, yy, 0, 0);
    
    Blunt_Damage = 9;
    Fire_Damage = 13;
    scr_skill_damage();
    
    if (instance_exists(target))
    {
        if (object_is_ancestor(target.object_index, o_unit))
        {
            if (scr_chance_value(99 - target.Knockback_Resistance))
                scr_cast_knockback(owner, target);
        }
    }
}
