if (instance_exists(o_verren_cart_prepare))
    scr_npc_set_global_info("is_quest", true);
else
    scr_npc_set_global_info("is_quest", false);

event_inherited();
