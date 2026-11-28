if (instance_exists(o_player))
{
    if (!ds_list_empty(o_player.lock_items))
        exit;
}

scr_create_context_menu("Use_key", "Open", "Hack_Lockpick", "Hack", "Break");
