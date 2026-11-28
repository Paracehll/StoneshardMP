event_inherited();
exit;

if (slotDestroyed)
    exit;

if (can_stack && alarm[1] == -1 && mouse_check_button_pressed(mb_left) && can_swap != -4)
{
    with (can_swap)
    {
        if (object_index == other.object_index && owner.object_index != o_trade_inventory && other.owner.object_index != o_trade_inventory && stack < other.stack_limit && stack_limit > other.stack && __is_undefined(ds_map_find_value(data, "delivery_time")))
        {
            stack += other.stack;
            scr_item_stack_build(true);
            
            with (other.id)
            {
                scr_item_select(false);
                audio_play_sound(drop_gui_sound, 3, 0);
                scr_item_destroy();
            }
            
            alarm[1] = 5;
        }
    }
}
