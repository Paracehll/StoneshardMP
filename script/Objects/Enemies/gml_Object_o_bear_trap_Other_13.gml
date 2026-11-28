event_inherited();

if (instance_exists(target))
{
    if (scr_chance_value(debuff_chance - (0.5 * target.Knockback_Resistance)))
        scr_effect_create(5922, 3, target, target);
    
    scr_effect_create(5930, irandom_range(6, 10), target, target);
}
