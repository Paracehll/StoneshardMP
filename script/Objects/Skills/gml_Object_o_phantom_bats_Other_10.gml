scr_damage_init();

if (instance_exists(owner) && instance_exists(target))
{
    Unholy_Damage = 13;
    event_inherited();
    
    with (target)
        scr_effect_create(5929, 9, id, id);
    
    if (instance_exists(o_player))
    {
        if (!disable)
        {
            with (instance_create_depth(target.x + irandom_range(-4, 4), target.y + irandom_range(-4, 4), 0, o_phantom_bats_impact))
            {
                angle = other.angle;
                owner = other.owner;
            }
        }
    }
}
