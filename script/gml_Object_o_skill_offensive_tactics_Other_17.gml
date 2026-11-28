tactics_exist = false;

if (instance_exists(o_player))
{
    if (scr_instance_exists_in_list(6095, o_player.buffs))
        tactics_exist = true;
}

event_inherited();
