if (alarm[1] != -1)
    exit;

if (!instance_exists(owner))
    exit;

if (owner.object_index == o_reward_container)
    exit;

if (owner.object_index == o_trade_inventory)
{
    if (o_player.all_money < price || object_index == o_inv_gold || object_index == o_inv_moneybag_trade)
    {
        audio_stop_sound(snd_gui_denied_sale);
        audio_play_sound(snd_gui_denied_sale, 5, 0);
        exit;
    }
}

var block = false;

with (o_inv_weapon_slot)
{
    if (children == other.id && wound_block)
        block = true;
}

if (!can_remove)
    block = true;

if (!select && instance_exists(o_player))
{
    if (global.skill_activate || !ds_list_empty(o_player.lock_items) || !can_press_gui())
        exit;
}

if (!is_allow_actions(true))
    exit;

if (can_pick && !block)
{
    if (!equipped || !ds_map_find_value(data, "is_cursed"))
    {
        if (keyboard_check(vk_alt) && owner.object_index != o_trade_inventory && !global.inv_select && is_allow_actions(true))
        {
            if (equipped)
            {
                if (!object_is(object_index, 4770) || object_is(object_index, 1136) || (can_equip && object_is(object_index, 4775)))
                {
                    with (equipped_id)
                        event_user(5);
                }
            }
            else if (!(instance_exists(o_stash_inventory) && instance_exists(o_trade_inventory)))
            {
                if (!object_is_ancestor(object_index, c_inv_moneybag))
                {
                    if (instance_is(scr_inventory_get_right_current(), 4748))
                    {
                        var _slot = o_inv_back.children;
                        
                        if (variable_global_exists("extra_back_slot_id") && global.extra_back_slot_id != -4)
                        {
                            var _ebsBag = object_is_ancestor(object_index, o_inv_backpack_parent) || (variable_instance_exists(id, "IsContainer") && IsContainer == true) || (variable_instance_exists(id, "cells_x_size") && cells_x_size > 0);
                            var _ebsTgt = -4;
                            var _ebsN = instance_number(o_inv_back);
                            
                            for (var _ebsK = 0; _ebsK < _ebsN; _ebsK++)
                            {
                                var _ebsInst = instance_find(o_inv_back, _ebsK);
                                
                                if ((_ebsInst == global.extra_back_slot_id) == _ebsBag)
                                    _ebsTgt = _ebsInst;
                            }
                            
                            if (_ebsTgt != -4)
                                _slot = _ebsTgt.children;
                        }
                        
                        if (slot != o_inv_back.slot)
                            event_user(5);
                        else if (!instance_exists(_slot) || scr_backpack_is_empty(_slot, o_inventory.id))
                            event_user(5);
                    }
                }
            }
        }
        else if (keyboard_check(vk_control) && owner.object_index != o_trade_inventory && !global.inv_select)
        {
            if (!(instance_exists(o_stash_inventory) && instance_exists(o_trade_inventory)))
            {
                if (!is_open)
                    event_user(15);
            }
        }
        else if (keyboard_check(vk_shift) && !global.inv_select)
        {
            var _left_container = scr_inventory_get_left_current();
            var _right_container = scr_inventory_get_right_current();
            var _target_place = (owner == _left_container) ? _right_container : _left_container;
            var _has_owner = scr_inv_atr("HasOwner");
            
            if (equipped)
            {
                if (can_pick && !equipped_id.wound_block && !ds_map_find_value(data, "is_cursed"))
                {
                    if (instance_exists(o_trade_inventory))
                    {
                        if (image_alpha == 1)
                            scr_trade_item(4749, 4748, id);
                    }
                    else if (scr_can_replace_item(id, _target_place, true) && scr_backpack_is_empty(id, _target_place))
                    {
                        if (scr_inventory_add(_target_place))
                        {
                            equipped = false;
                            equipped_id = -4;
                            
                            if (!audio_is_playing(drop_gui_sound))
                                audio_play_sound(drop_gui_sound, 4, 0);
                            
                            scr_item_placed();
                        }
                    }
                }
            }
            else if (instance_exists(o_trade_inventory))
            {
                if (owner == o_trade_inventory.id)
                    scr_trade_item(4748, 4749, id);
                else if (image_alpha == 1)
                    scr_trade_item(4749, 4748, id);
            }
            else if (instance_exists(o_container_parent) || instance_exists(o_stash_inventory) || instance_exists(o_craftingMenu))
            {
                var _is_replace = false;
                
                if (can_stack)
                {
                    var _target_place_only = instance_number(o_container_parent) == 2;
                    _is_replace = scr_inventory_stack(_target_place, id, true, false, true, _target_place_only);
                }
                else if (scr_can_replace_item(id, _target_place, true) && scr_backpack_is_empty(id, _target_place))
                {
                    _is_replace = scr_inventory_add(_target_place);
                }
                
                if (_is_replace)
                {
                    equipped = false;
                    equipped_id = -4;
                    equipped_highlight_alpha = 0;
                    
                    if (!audio_is_playing(drop_gui_sound))
                        audio_play_sound(drop_gui_sound, 4, 0);
                    
                    scr_item_placed();
                    scr_steal();
                    scr_allturn();
                }
            }
        }
        else if (select == 0 && !global.inv_select)
        {
            scr_item_select(true);
            
            if (equipped)
                was_equipped = true;
            
            equipped = false;
            equipped_id = -4;
            equipped_highlight_alpha = 0;
            event_user(1);
            alarm[1] = 5;
            audio_play_sound(pickup_sound, 4, 0);
        }
    }
}

exit;
