if (!instance_exists(o_player))
    exit;

if (!last_activated)
{
    if (!scr_instance_exists_in_list(361, o_player.buffs))
        scr_map_kd_decrease();
}
else
{
    last_activated = false;
}

if (!first_turn)
{
    if (cd_delay && save_counter)
    {
        save_counter--;
        
        if (save_counter == 0)
            cd_delay = false;
    }
}

first_turn = false;
