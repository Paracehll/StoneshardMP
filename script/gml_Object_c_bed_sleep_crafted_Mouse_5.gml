if (!is_execute && instance_exists(o_player) && ds_list_empty(o_player.lock_items))
    scr_create_context_menu("Sleep", "Take Bed");
