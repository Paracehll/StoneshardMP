var _item_id = id;
var _item_select = select;
var _item_select_cell_id = -4;
x = global.guiMouseX + select_offset_x;
y = global.guiMouseY + select_offset_y;
scr_guiVisibleUpdate(id, true);
select_cell_id = -4;
select_cells_count = 0;
can_swap = -4;
draw_back = false;
trade_indicate = false;
highlight_index = -1;
select_cell_id = scr_item_select_cell_find_nearest(x, y);

if (select_cell_id != -4)
{
    x = select_cell_id.x;
    y = select_cell_id.y;
    draw_back = true;
}

_item_select_cell_id = select_cell_id;

if (_item_select_cell_id != -4)
{
    var _meeting_cell_id = _item_select_cell_id;
    var _meeting_cell_owner = scr_inventory_cell_get_owner(_item_select_cell_id);
    var _meeting_cell_container_index = scr_inventory_cell_get_container_index(_item_select_cell_id);
    var _meeting_cell_column = _meeting_cell_id.column;
    var _meeting_cell_row = _meeting_cell_id.row;
    var _meeting_cells_array = [];
    var _meeting_cells_array_length = 0;
    
    for (var _c = 0; _c < cells_x; _c++)
    {
        for (var _r = 0; _r < cells_y; _r++)
        {
            var _target_cell = scr_inventory_container_get_cell_by_coords(_meeting_cell_owner, _meeting_cell_container_index, _meeting_cell_column + _c, _meeting_cell_row + _r);
            
            if (_target_cell != -4)
                array_push(_meeting_cells_array, _target_cell);
        }
    }
    
    _meeting_cells_array_length = array_length(_meeting_cells_array);
    var _meeting_cells_valid_count = 0;
    
    for (var _i = 0; _i < _meeting_cells_array_length; _i++)
    {
        with (_meeting_cells_array[_i])
        {
            var _can_place = scr_inventory_cell_get_item_id(id) == -4 && scr_can_replace_item(_item_id, id, false) && scr_item_can_add_to_container(scr_inventory_cell_get_type(), _item_id, false) && scr_backpack_is_empty(_item_id, owner);
            
            if (_can_place)
                _meeting_cells_valid_count++;
        }
    }
    
    if (instance_is(_meeting_cell_owner, 4749) && !instance_is(owner, 4749))
    {
        select_cells_count = _meeting_cells_array_length;
        highlight_index = (image_alpha == 1 && object_index != o_inv_gold && o_trade_inventory.owner.gold >= price) ? 0 : 1;
    }
    else
    {
        select_cells_count = _meeting_cells_valid_count;
        highlight_index = (select_cells_count == cells) ? 0 : 1;
    }
}

if (slotDestroyed)
    exit;

var _is_exit = false;
var _slotID = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 8074, [_item_id], []);

with (_slotID)
{
    if (mouse_check_button_pressed(mb_left) && _item_select && _item_id.alarm[1] == -1 && object_is_ancestor(object_index, c_inv_moneybag) && _item_id.owner.object_index != o_trade_inventory && owner.object_index != o_trade_inventory && scr_item_can_add_to_container(id, _item_id))
    {
        if (object_is_ancestor(object_index, c_inv_moneybag))
            _item_id.draw_back = false;
        
        if (!is_open)
        {
            var _cell = -4;
            var _container_index = 0;
            var _cellIndex = scr_inv_container_add(_item_id);
            
            if (object_is(object_index, 1560))
                scr_sort_sling_quiver(ds_map_find_value(data, "lootList"), cells_x_size * 2);
            
            if (_cellIndex != -4)
            {
                _cell = _cellIndex[0];
                _container_index = _cellIndex[1];
            }
            
            if (_cell != -4)
            {
                var _loot_list = ds_map_find_value(data, "lootList");
                var _data = data;
                
                with (_item_id)
                {
                    var _id_name = object_get_name(object_index);
                    
                    if (object_index == o_inv_slot)
                    {
                        _id_name = ds_map_find_value(data, "idName");
                    }
                    else if (object_is(object_index, 1136))
                    {
                        if (object_index == o_inv_lantern_axonian)
                        {
                            var _timestamp = scr_timeGetTimestamp();
                            ds_map_replace(data, "Timestamp", _timestamp);
                        }
                        
                        scr_torch_off();
                        
                        if (object_is(object_index, 2043))
                            scr_lamp_attach_to_belt(false);
                    }
                    
                    scr_item_set_stollen();
                    var _item = scr_save_item_single(_id_name, ds_map_clone(data), _container_index, _cell, i_index, charge, stack, equipped, is_deactivated, "N/A");
                    ds_list_add(_loot_list, _item);
                    ds_list_mark_as_list(_loot_list, ds_list_size(_loot_list) - 1);
                    
                    if (object_index == o_inv_gold)
                        scr_stack_data_replace(0, stack, _data);
                    else if (object_is_ancestor(object_index, o_inv_bag_parent))
                        scr_stack_data_replace(0, ds_map_find_value(data, "Stack"), _data);
                    
                    scr_item_select(false);
                    owner = -4;
                    scr_item_placed();
                    
                    if (object_index == o_inv_tinker)
                    {
                        with (o_db_crowbar)
                            event_user(6);
                    }
                    
                    audio_play_sound(drop_gui_sound, 4, 0);
                    scr_item_destroy(id, false);
                    scr_allturn();
                    
                    with (other.id)
                    {
                        if (object_is(object_index, 5034))
                        {
                            var _list = ds_map_find_value(data, "lootList");
                            var _size = ds_list_size(_list);
                            ammo_order = [];
                            
                            for (var i = 0; i < _size; i++)
                            {
                                _item = ds_list_find_value(_list, i);
                                _item_id = ds_list_find_value(_item, 0);
                                
                                if (!scr_array_contains(ammo_order, _item_id))
                                    array_push(ammo_order, _item_id);
                            }
                        }
                    }
                    
                    _is_exit = true;
                }
            }
            else if (instance_exists(_item_id) && !instance_exists(o_container_parent) && !instance_exists(o_craftingMenu) && !instance_exists(o_stash_inventory))
            {
                event_user(14);
                _is_exit = true;
                exit;
            }
            else
            {
                _is_exit = true;
                exit;
            }
        }
        
        if (is_open)
        {
            var _is_add = false;
            var _has_owner = scr_inv_atr("HasOwner");
            
            if (_item_id.can_stack)
            {
                if (instance_exists(o_container_parent))
                {
                    if (scr_inventory_stack(o_container_parent.id, _item_id, false))
                        _is_add = true;
                    else
                        _is_exit = true;
                }
            }
            else if (scr_inventory_add(4753, _item_id))
            {
                _is_add = true;
            }
            
            if (_is_add)
            {
                with (_item_id)
                {
                    scr_item_select(false);
                    scr_item_placed();
                    audio_play_sound(drop_gui_sound, 4, 0);
                }
                
                event_user(1);
                scr_allturn();
                _is_exit = true;
            }
        }
    }
    else if (instance_exists(_item_id.owner))
    {
        if (_item_id.owner.object_index == o_trade_inventory)
            exit;
        
        if (instance_exists(owner))
        {
            if (owner.object_index == o_trade_inventory)
                exit;
            
            if (!scr_item_can_add_to_container(owner, _item_id))
                exit;
        }
        
        if (_item_id.is_open)
            exit;
    }
}

if (_is_exit)
    exit;

if (slotDestroyed)
    exit;

if (!instance_is(_item_id.owner, 4749))
{
    if (_item_select_cell_id != -4)
    {
        if (!instance_is(scr_inventory_cell_get_owner(_item_select_cell_id), 4749))
            can_swap = scr_item_select_get_swap_id(_item_id, _item_select_cell_id);
    }
    else
    {
        can_swap = scr_item_select_get_swap_id(_item_id);
    }
}

if (can_swap != -4 && can_stack && alarm[1] == -1 && mouse_check_button_pressed(mb_left))
{
    var _has_owner = scr_inv_atr("HasOwner");
    
    with (can_swap)
    {
        if (object_index == other.object_index && owner.object_index != o_trade_inventory && other.owner.object_index != o_trade_inventory && stack < other.stack_limit && stack_limit > other.stack && __is_undefined(ds_map_find_value(data, "delivery_time")))
        {
            var _has_owner_swap = scr_inv_atr("HasOwner");
            stack += other.stack;
            scr_item_stack_build(true);
            
            if (_has_owner == UnknownEnum.Value_1 || _has_owner_swap == UnknownEnum.Value_1)
                scr_npc_catch_stealer();
            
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

if (slotDestroyed)
    exit;

var _twohandedBlocked = false;

if (hands == 2)
{
    if (o_inv_right_hand.wound_block || o_inv_left_hand.wound_block || o_inv_left_hand.is_cursed || o_inv_right_hand.is_cursed)
        _twohandedBlocked = true;
}

if (!_twohandedBlocked && is_allow_actions(true))
{
    var _equipID = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 4768, [], [8074]);
    
    with (_equipID)
    {
        if (!is_lock && !wound_block)
        {
            if (image_xscale > 0)
            {
                if (slot == _item_id.slot)
                {
                    if (children == -4)
                    {
                        subframe_index = 2;
                        subframe_alpha = 0.2;
                    }
                    else if (children.can_remove)
                    {
                        children.equipped_highlight_index = 2;
                        children.equipped_highlight_alpha = 0.2;
                        subframe_index = 2;
                    }
                    else
                    {
                        children.equipped_highlight_index = 1;
                        children.equipped_highlight_alpha = 0.2;
                        subframe_index = 3;
                    }
                }
                else if (children == -4)
                {
                    subframe_index = 3;
                    subframe_alpha = 0.2;
                }
                else if (instance_exists(children) && children.equipped && object_is_ancestor(children.object_index, o_inv_backpack_parent))
                {
                    children.equipped_highlight_index = 2;
                    children.equipped_highlight_alpha = 0.2;
                    subframe_index = 2;
                }
                else
                {
                    children.equipped_highlight_index = 1;
                    children.equipped_highlight_alpha = 0.2;
                    subframe_index = 3;
                }
                
                if (!_item_id.equipped && slot == _item_id.slot && _item_id.alarm[1] < 0 && mouse_check_button_pressed(mb_left) && subframe_index != 3)
                {
                    var _can_equip = true;
                    
                    if (_item_id.can_equip && _item_id.owner.object_index == o_trade_inventory)
                    {
                        if (o_player.all_money < _item_id.price)
                        {
                            _can_equip = false;
                        }
                        else
                        {
                            _item_id.owner = owner;
                            scr_trade_item(4748, 4749, _item_id, 0);
                        }
                    }
                    
                    _item_id.owner = owner;
                    
                    if (_can_equip)
                    {
                        var _children_prev = children;
                        
                        if (children != -4)
                        {
                            with (children)
                            {
                                equipped = false;
                                equipped_id = -4;
                                equipped_highlight_alpha = 0;
                                was_equipped = false;
                                event_user(1);
                                alarm[1] = 10;
                            }
                        }
                        
                        children = _item_id;
                        
                        with (_item_id)
                        {
                            audio_play_sound(drop_gui_sound, 4, 0);
                            scr_itemCharSpritesInit();
                            equipped = other.equipped_number;
                            equipped_id = other.id;
                            scr_item_placed();
                            was_equipped = false;
                            event_user(1);
                            scr_steal();
                        }
                        
                        other.depth = depth - 1;
                        scr_guiContainerChildAdd(id, other.id);
                        scr_guiLayoutOffsetUpdate(other.id, (sprite_width - other.sprite_width) / 2, (sprite_height - other.sprite_height) / 2);
                        scr_guiContainerRebuild(id);
                        scr_guiContainerUpdate(id);
                        
                        with (_item_id)
                            scr_item_select(false);
                        
                        with (_children_prev)
                            scr_item_select(true);
                        
                        event_user(6);
                        
                        if (ds_map_find_value(_item_id.data, "is_cursed"))
                            audio_play_sound(choose(snd_cursed_item_apply_st_1, snd_cursed_item_apply_st_2, snd_cursed_item_apply_st_3), 4, 0);
                        
                        scr_weapon_is_change();
                        scr_allturn();
                        
                        if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
                            scr_skill_call_buff(6161, 5376, children);
                    }
                }
            }
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
