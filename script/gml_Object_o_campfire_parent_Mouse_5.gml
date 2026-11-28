if (instance_exists(o_player) && is_allow_actions() && ds_list_empty(o_player.lock_items) && ds_list_empty(o_player.lock_turn))
    scr_create_context_menu("Cook", "Fire");
