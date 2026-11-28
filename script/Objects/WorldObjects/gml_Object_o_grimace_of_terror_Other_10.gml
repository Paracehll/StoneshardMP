event_user(1);

if (instance_exists(owner))
    Psionic_Damage = 9;

with (target)
    Body_Part_target = scr_choose_body_part("head");

event_inherited();

with (owner)
    scr_noise_source_produce(12);

if (instance_exists(target) && !is_shield_block)
{
    if (scr_chance_value(100 - target.Psionic_Resistance))
        scr_effect_create(5922, 3, target, owner);
}

if (instance_exists(owner))
{
    with (o_vamp)
    {
        if (scr_tile_distance(id, other.owner) < other.owner.VSN)
            scr_effect_create(6107, 9, id, id);
    }
}
