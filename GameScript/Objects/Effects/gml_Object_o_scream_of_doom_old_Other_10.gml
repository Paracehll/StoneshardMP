event_user(1);

if (instance_exists(owner))
    Psionic_Damage = 6;

with (target)
    Body_Part_target = scr_choose_body_part("head");

with (owner)
    scr_noise_source_produce(10);

damage = 75;
event_inherited();

if (instance_exists(target) && !is_shield_block)
{
    if (scr_chance_value(75 - target.Psionic_Resistance))
    {
        if (choose(0, 1))
            scr_effect_create(5920, 2, target, owner);
        else
            scr_effect_create(5917, 2, target, owner);
    }
}
