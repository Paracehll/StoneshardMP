if (!is_enemy_skill)
{
    if (is_open)
    {
        if (!last_activated)
        {
            if (!scr_instance_exists_in_list(361, o_player.buffs))
                scr_map_kd_decrease();
        }
        else
        {
            last_activated = false;
        }
    }
}

if (in_focus || is_open)
    event_user(7);
