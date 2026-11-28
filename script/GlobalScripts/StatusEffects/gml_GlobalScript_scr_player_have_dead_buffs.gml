function scr_player_have_dead_buffs()
{
    with (o_player)
    {
        if (scr_instance_exists_in_list(5921) || scr_instance_exists_in_list(6043) || scr_instance_exists_in_list(5912) || scr_instance_exists_in_list(5913) || scr_instance_exists_in_list(6026) || scr_instance_exists_in_list(6032) || scr_instance_exists_in_list(6038) || scr_instance_exists_in_list(6042) || scr_instance_exists_in_list(5911) || scr_instance_exists_in_list(1589))
            return true;
    }
    
    return false;
}
