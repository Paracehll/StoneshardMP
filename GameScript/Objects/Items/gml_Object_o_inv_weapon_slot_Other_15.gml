if (children > 0)
{
    with (children)
    {
        if (!ds_map_find_value(data, "is_cursed") && !other.wound_block && can_remove)
        {
            if (!scr_inventory_add(owner))
            {
                if (global.inv_select || (instance_exists(o_trade_inventory) && (object_is_ancestor(object_index, o_inv_quiver_parent) || object_is_ancestor(object_index, o_inv_ammunition_parent))))
                {
                    forced_drop = true;
                    event_user(15);
                    exit;
                }
                
                equipped = 0;
                equipped_id = -4;
                equipped_highlight_alpha = 0;
                scr_item_select(true);
                event_user(1);
                alarm[1] = 5;
                audio_play_sound(pickup_sound, 4, 0);
                exit;
            }
            
            if (!other.sound_is_play)
                audio_play_sound(drop_gui_sound, 4, 0);
            
            equipped = false;
            equipped_id = -4;
            equipped_highlight_alpha = 0;
            other.children = -4;
            scr_weapon_is_change();
            scr_item_placed();
            
            if (onStart_equipped)
                onStart_equipped = false;
            
            if (!forced_drop)
                scr_allturn();
            
            forced_drop = false;
        }
    }
}
