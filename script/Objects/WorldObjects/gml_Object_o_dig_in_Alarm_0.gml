if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
        scr_effect_create(1673, 2, id, id);
}

event_inherited();
