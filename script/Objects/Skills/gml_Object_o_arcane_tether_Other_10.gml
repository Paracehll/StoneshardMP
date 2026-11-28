event_user(1);

if (instance_exists(owner) && instance_exists(target))
{
    Arcane_Damage = 18 * (1 + (owner.Arcanistic_Power / 100));
    event_inherited();
    
    if (instance_exists(target) && !is_shield_block)
    {
        var _is_knockback = false;
        var _knockback_chance = (100 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100)) - target.Knockback_Resistance;
        
        if (scr_chance_value(_knockback_chance))
            _is_knockback = scr_cast_knockback(owner, target, min(scr_tile_distance(owner, target) - 1, 3), true);
        
        scr_skill_call_passive(654, owner, target, false, "", _is_knockback);
    }
}
