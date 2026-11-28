event_inherited();

if (passive_skill_is_open && duration > 1)
{
    if (is_player(target))
    {
        scr_skill_change_KD(6423);
    }
    else
    {
        with (target)
            scr_map_kd_decrease();
    }
}
