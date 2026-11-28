event_inherited();

if (instance_exists(target) && instance_exists(owner))
{
    if (target.id == owner.id)
    {
        passive_skill_is_open = scr_passive_skill_is_open(4592, target);
        
        if (passive_skill_is_open)
        {
            ds_map_add(data, "Arcanistic_Power", 50);
            ds_map_add(data, "Miracle_Chance", 25);
            ds_map_add(data, "Knockback_Resistance", 250);
        }
    }
    
    with (target)
    {
        other.target_can_speak = can_speak;
        can_speak = false;
        ds_map_add(other.data, "Damage_Received", -50);
        ds_map_add(other.data, "EVS", -100);
        ds_map_add(other.data, "PRR", -100);
        ds_map_add(other.data, "CTA", -100);
    }
}

effect_id = scr_onUnitEffectCreate(target, 1989, -400);
effect_id2 = scr_onUnitEffectCreate(target, 1841, -401, 0, 0, true);
