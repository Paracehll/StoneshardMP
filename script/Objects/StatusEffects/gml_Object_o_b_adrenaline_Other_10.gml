if (stage >= 3)
{
    if (is_player(target))
    {
        with (o_skill_ico)
        {
            if (is_open && !passive)
            {
                scr_map_kd_decrease();
                
                with (child_skill)
                    scr_map_kd_decrease();
            }
        }
    }
    else
    {
        with (target)
            scr_map_kd_decrease();
    }
}

if (stage == 6)
{
    with (target)
    {
        if (HP < (max_hp * 0.4))
            scr_restore_hp(id, 0.04 * max_hp, scr_actionsLogGetName(other.id));
    }
}

event_inherited();
