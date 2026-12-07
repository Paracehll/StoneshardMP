if (instance_exists(o_player) && !ds_list_empty(o_player.lock_items))
    exit;

if (owner.object_index == o_trade_inventory)
    scr_create_context_menu("Buy");
else
    scr_create_context_menu("Sell", "Load_Ammo", "Switch_Ammo", "Remove", "Replace", "Equip", "Play", "Use", "Attach_to_Belt", "Eat", "Use_scroll", "Toggle_Visor", "Stack", "Flay", "Repair", "Use_Fragment", "Take_Apart", "Douse", "Throw_Sling", "Throw_Fire_Torch", "Throw", "Split_Stack", "Drain", "Drop");
