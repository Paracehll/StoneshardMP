event_inherited();

if (can_skill_use)
{
    if (instance_exists(o_player))
    {
        if (!(scr_instance_exists_in_list(6043, o_player.buffs) || scr_instance_exists_in_list(5948, o_player.buffs)))
            can_skill_use = false;
    }
}
