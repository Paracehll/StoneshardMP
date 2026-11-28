if (select)
{
    event_user(11);
    
    if (slotDestroyed)
        exit;
    
    if (alarm[1] == -1 && mouse_check_button_pressed(mb_left))
    {
        if (select_cell_id != -4)
        {
            var _select_cell = select_cell_id;
            var _select_cell_owner = scr_inventory_cell_get_owner(_select_cell);
            event_user(1);
            
            if (select_cells_count >= cells)
            {
                var _trade = false;
                
                if (instance_exists(o_trade_inventory))
                {
                    if (instance_is(owner, 4749) && !instance_is(_select_cell_owner, 4749))
                    {
                        if (o_player.all_money < price)
                        {
                            audio_stop_sound(snd_gui_denied_sale);
                            audio_play_sound(snd_gui_denied_sale, 5, 0);
                            exit;
                        }
                        
                        scr_trade_item(4748, 4749, id, false);
                        _trade = true;
                    }
                    
                    if (!instance_is(owner, 4749) && instance_is(_select_cell_owner, 4749))
                    {
                        if (highlight_index == 1)
                        {
                            audio_stop_sound(snd_gui_denied_sale);
                            audio_play_sound(snd_gui_denied_sale, 5, 0);
                            exit;
                        }
                        
                        scr_trade_item(4749, 4748, id);
                        exit;
                    }
                }
                
                var _previous_owner = owner;
                owner = _select_cell_owner;
                equipped = false;
                equipped_id = -4;
                equipped_highlight_alpha = 0;
                scr_item_select(false);
                scr_item_placed();
                event_user(1);
                scr_item_attach_to_cell(id, _select_cell);
                
                if (gml_Script_scr_bounty_shop_is_open())
                {
                    gml_Script_scr_bounty_shop_update_special_price(id);
                    scr_gold_count();
                }
                
                audio_play_sound(drop_gui_sound, 4, 0);
                
                with (o_floor_target)
                    draw_cursor = true;
                
                scr_steal();
                
                with (o_player)
                    scr_atr_calc(id);
                
                if (_trade)
                {
                    with (o_trade_inventory)
                    {
                        if (category != "all")
                            event_user(1);
                        else
                            event_user(2);
                    }
                }
                
                if (was_equipped || owner != _previous_owner)
                {
                    scr_weapon_is_change();
                    scr_allturn();
                    was_equipped = false;
                }
            }
            else if (can_swap != -4)
            {
                if (!can_swap.equipped)
                {
                    var _previous_owner = owner;
                    owner = _select_cell_owner;
                    equipped = false;
                    equipped_id = -4;
                    equipped_highlight_alpha = 0;
                    scr_item_select(false);
                    scr_item_placed();
                    event_user(1);
                    
                    with (can_swap)
                    {
                        scr_item_select(true);
                        event_user(1);
                        alarm[1] = 10;
                    }
                    
                    scr_item_attach_to_cell(id, _select_cell);
                    audio_play_sound(drop_gui_sound, 4, 0);
                    scr_steal();
                    
                    if (owner != _previous_owner)
                        scr_allturn();
                    
                    can_swap = -4;
                }
            }
        }
        
        if (select_cells_count != cells && !instance_is_array(owner, [4749, 1970]))
        {
            var _dropped = true;
            var _meetingInstancesList = __dsDebuggerListCreate();
            var _meetingInstancesListSize = instance_place_list(x, y, 4018, _meetingInstancesList, false);
            
            if (_meetingInstancesListSize)
            {
                var _i = 0;
                
                while (_i < _meetingInstancesListSize)
                {
                    var _meetingObjectIndex = ds_list_find_value(_meetingInstancesList, _i).object_index;
                    
                    if (_meetingObjectIndex != 6850)
                    {
                        _dropped = false;
                        break;
                    }
                    else
                    {
                        _i++;
                    }
                }
            }
            
            _meetingInstancesList = __dsDebuggerListDestroy(_meetingInstancesList);
            
            if (_dropped)
                event_user(15);
        }
    }
}
