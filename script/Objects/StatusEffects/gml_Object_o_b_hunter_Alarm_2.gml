if (instance_exists(target) && scr_passive_skill_is_open(6503, target))
{
    if (scr_instance_exists_in_list(6071, target.buffs))
        stage++;
}

event_inherited();
