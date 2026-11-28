event_inherited();

if (instance_exists(target))
{
    if (scr_chance_value(100 - (0.5 * target.Knockback_Resistance)))
        scr_effect_create(5930, irandom_range(4, 6), target);
    
    if (scr_chance_value(100 - (0.5 * target.Knockback_Resistance)))
        scr_effect_create(5922, 2, target);
    
    if (scr_chance_value(100 - (0.5 * target.Knockback_Resistance)))
        scr_effect_create(5917, 2, target);
}

duration--;

if (duration <= 0)
{
    instance_destroy();
    scr_simple_particles_create(24, 4);
}
