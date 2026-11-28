if (instance_exists(o_player))
{
    if (!ds_list_empty(o_player.lock_items))
        exit;
}

if (is_allow_actions())
    scr_create_context_menu("Open", "Use_key", "Hack_Lockpick", "Hack");
