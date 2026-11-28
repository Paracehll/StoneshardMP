if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
        scr_skill_attack();
}

event_inherited();
