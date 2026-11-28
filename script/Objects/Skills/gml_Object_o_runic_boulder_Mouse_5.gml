if (is_allow_actions() && instance_exists(o_player) && ds_list_empty(o_player.lock_attack))
{
    if (is_player(owner))
        scr_create_context_menu("Break", "Destroy_Boulder", "Destroy_All_Boulder");
    else
        scr_create_context_menu("Break");
}
