exit;

if (instance_exists(o_player))
{
    if (!ds_list_empty(o_player.lock_items))
        exit;
}

if (children > 0 && instance_exists(children))
{
    if (!children.can_remove)
        exit;
}

with (children)
{
    if (!global.skill_activate && can_press_gui())
    {
        if (keyboard_check(vk_alt) && is_allow_actions(true))
        {
            if (!object_is_ancestor(object_index, o_inv_consum) || (can_equip && object_is_ancestor(object_index, o_inv_consum_passive)))
            {
                with (other.id)
                    event_user(5);
            }
        }
        else if (keyboard_check(vk_shift))
        {
            if (can_pick && !other.wound_block && !ds_map_find_value(data, "is_cursed"))
            {
                if (instance_exists(o_trade_inventory))
                {
                    if (image_alpha == 1)
                        scr_trade_item(4749, 4748, id);
                }
                else if (instance_exists(o_container_parent))
                {
                    if (scr_can_replace_item(id, 4753, true) && scr_backpack_is_empty(id, o_container_parent.id))
                    {
                        if (scr_inventory_add(4753))
                        {
                            equipped = false;
                            equipped_id = -4;
                            
                            if (!audio_is_playing(drop_gui_sound))
                                audio_play_sound(drop_gui_sound, 4, 0);
                        }
                    }
                }
                else if (instance_exists(o_stash_inventory))
                {
                    if (scr_can_replace_item(id, 2464, true))
                    {
                        if (scr_inventory_add(2464))
                        {
                            equipped = false;
                            equipped_id = -4;
                            equipped_highlight_alpha = 0;
                            
                            if (!audio_is_playing(drop_gui_sound))
                                audio_play_sound(drop_gui_sound, 4, 0);
                        }
                    }
                }
            }
        }
        else if (!other.wound_block)
        {
            event_perform(ev_mouse, ev_left_press);
        }
    }
}
