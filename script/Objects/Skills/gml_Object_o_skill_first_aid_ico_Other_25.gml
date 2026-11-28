event_inherited();

if (instance_exists(o_player))
{
    if (!scr_instance_exists_in_list(5965, o_player.buffs) && o_player.HP == o_player.max_hp)
        can_skill_use = false;
}
