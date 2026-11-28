if (!instance_exists(owner) || !instance_exists(target))
    exit;

if (!instance_is(target, 1389))
    event_inherited();
else
    scr_effect_create(6118, 2, target, target);

if (damage_done > 0)
{
    if (instance_exists(target))
    {
        if (object_is_ancestor(target.object_index, o_unit))
        {
            if (scr_chance_value(50 - target.Poison_Resistance))
                scr_effect_create(choose(5911, 5941, 5940), 3, target, target);
        }
    }
}

event_user(1);
