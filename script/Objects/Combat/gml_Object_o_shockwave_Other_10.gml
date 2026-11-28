scr_damage_init();

if (instance_exists(owner) && instance_exists(target))
{
    if (target == owner)
        exit;
    
    var _dist = scr_tile_distance(target, owner);
    Blunt_Damage = 30 * (1 + (0.1 * _dist));
    event_inherited();
    
    if (is_hit)
    {
        if (scr_chance_value(150 - target.Knockback_Resistance))
            scr_cast_knockback(owner, target);
    }
    
    if (instance_exists(o_player))
    {
        if (!disable)
        {
            with (instance_create_depth((target.x + irandom_range(-4, 4)) - 13, (target.y + irandom_range(-4, 4)) - 13, 0, o_shockwave_impact))
            {
                angle = other.angle;
                owner = other.owner;
            }
        }
    }
}
