if (is_deactivated)
    exit;

if (hands == 2)
{
    if (o_inv_right_hand.wound_block || o_inv_left_hand.wound_block || o_inv_left_hand.is_cursed || o_inv_right_hand.is_cursed)
        exit;
}

if (!select)
{
    var _id = id;
    var equip_done = false;
    var _weapon_slot = -4;
    
    if (!equipped)
    {
        var _slotsPriorityArray = [];
        var _slotsPriorityArrayLength = 0;
        
        if (ds_map_find_value(data, "Metatype") == "Weapon")
            array_push(_slotsPriorityArray, 4778, 4780);
        else
            array_push(_slotsPriorityArray, 4780, 4778);
        
        array_push(_slotsPriorityArray, 4783, 5523, 4790, 4785, 4782, 4784, 4787, 4789, 4786);
        _slotsPriorityArrayLength = array_length(_slotsPriorityArray);
        
        for (var _i = 0; _i < _slotsPriorityArrayLength; _i++)
        {
            with (_slotsPriorityArray[_i])
            {
                if (image_xscale > 0 && slot == other.slot && !is_lock && !wound_block)
                {
                    var _ebsSkip = false;
                    
                    if (slot == "Back" && variable_global_exists("extra_back_slot_id") && global.extra_back_slot_id != -4)
                    {
                        var _ebsIsExtra = id == global.extra_back_slot_id;
                        var _ebsItemBag = object_is_ancestor(other.object_index, o_inv_backpack_parent) || (variable_instance_exists(other.id, "IsContainer") && other.IsContainer == true) || (variable_instance_exists(other.id, "cells_x_size") && other.cells_x_size > 0);
                        
                        if ((_ebsIsExtra && !_ebsItemBag) || (!_ebsIsExtra && _ebsItemBag))
                            _ebsSkip = true;
                    }
                    
                    if (!_ebsSkip)
                    {
                        if (children < 0)
                        {
                            scr_item_cells_update(_id, false);
                            scr_equip_code();
                            equip_done = true;
                        }
                        else
                        {
                            _weapon_slot = id;
                        }
                    }
                }
            }
            
            if (equip_done)
                break;
        }
        
        if (!equip_done && _weapon_slot != -4)
        {
            with (_weapon_slot)
            {
                var _is_remove = false;
                
                with (children)
                {
                    if (can_stack && stack < stack_limit && _id.can_stack && _id.object_index == object_index)
                    {
                        stack += _id.stack;
                        
                        if (stack > stack_limit)
                        {
                            _id.stack = abs(stack_limit - stack);
                            stack = stack_limit;
                        }
                        else
                        {
                            _id.stack = 0;
                        }
                        
                        scr_item_stack_build(false);
                        audio_play_sound(drop_gui_sound, 4, 0);
                        scr_allturn();
                        
                        with (_id)
                        {
                            if (stack == 0)
                                scr_item_destroy();
                            else
                                scr_item_stack_build(false);
                        }
                    }
                    else if (can_remove)
                    {
                        if (scr_inventory_add(owner))
                        {
                            _is_remove = true;
                        }
                        else if (!global.inv_select)
                        {
                            _is_remove = scr_inventory_add(owner);
                            
                            if (!_is_remove)
                            {
                                scr_item_cells_update(_id, true);
                                forced_drop = true;
                                event_user(15);
                                _is_remove = true;
                            }
                        }
                        
                        if (_is_remove)
                        {
                            equipped = false;
                            equipped_id = -4;
                            equipped_highlight_alpha = 0;
                            scr_item_placed();
                            other.children = -4;
                        }
                    }
                }
                
                if (children == -4)
                {
                    scr_item_cells_update(_id, false);
                    scr_equip_code();
                }
            }
        }
        
        if (equipped)
        {
            if (ds_map_find_value(data, "idName") == "Rusted Shackles")
            {
                with (o_player)
                {
                    if (!scr_instance_exists_in_list(5923))
                        scr_effect_create(5923, 100);
                }
            }
            
            if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
                scr_skill_call_buff(6161, 5376, id);
            
            if (!onStart_equipped)
            {
                audio_play_sound(drop_gui_sound, 4, 0);
                scr_allturn();
            }
            
            onStart_equipped = false;
        }
        
        with (o_player)
            scr_atr_calc(id);
    }
}
