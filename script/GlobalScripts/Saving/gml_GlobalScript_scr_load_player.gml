function scr_load_player(arg0)
{
    if (__is_undefined(arg0))
        arg0 = global.inventoryDataList;
    
    for (var j = 0; j < ds_list_size(arg0); j++)
    {
        var list = ds_list_find_value(arg0, j);
        var _idName = ds_list_find_value(list, 0);
        var _dataMap = ds_list_find_value(list, 1);
        var _containerIndex = ds_list_find_value(list, 2);
        var _cellIndex = ds_list_find_value(list, 3);
        var _imageIndex = ds_list_find_value(list, 4);
        var _charge = ds_list_find_value(list, 5);
        var _stack = ds_list_find_value(list, 6);
        var _equipped = ds_list_find_value(list, 7);
        var _deactivated = ds_list_find_value(list, 8);
        var _equippedSlotName = ds_list_find_value(list, 9);
        var _equippedSlotID = -4;
        var _item = -4;
        var _num_equip = 0;
        var _asset = __asset_get_index(_idName);
        
        if (_asset != -1)
        {
            ds_list_set(list, 0, _asset);
            _idName = _asset;
        }
        
        var _is_real = is_real(_idName);
        
        if (!_is_real)
            _item = scr_inventory_add_weapon(_idName, -4, false, false, false);
        else
            _item = scr_inventory_add_item(_idName, id, _stack, false, -4, false);
        
        if (_item != -4)
        {
            with (_item)
            {
                var _name = ds_map_find_value(data, "Name");
                data = __dsDebuggerMapDestroy(data);
                data = ds_map_clone(_dataMap);
                
                if (_is_real)
                {
                    if (!__is_undefined(_name))
                        ds_map_replace(data, "Name", _name);
                }
                
                var _foundPlace = false;
                
                if (_equippedSlotName != "N/A")
                {
                    _equippedSlotID = instance_find(__asset_get_index(_equippedSlotName), 0);
                    
                    if (_equippedSlotName == "o_inv_back" && variable_global_exists("extra_back_slot_id") && global.extra_back_slot_id != -4 && instance_exists(global.extra_back_slot_id) && instance_number(o_inv_back) > 1)
                    {
                        var _ebsBag = object_is_ancestor(object_index, o_inv_backpack_parent) || (variable_instance_exists(id, "IsContainer") && IsContainer == true) || (variable_instance_exists(id, "cells_x_size") && cells_x_size > 0);
                        
                        if (_ebsBag)
                        {
                            _equippedSlotID = global.extra_back_slot_id;
                        }
                        else
                        {
                            var _ebsN = instance_number(o_inv_back);
                            
                            for (var _ebsK = 0; _ebsK < _ebsN; _ebsK++)
                            {
                                if (instance_find(o_inv_back, _ebsK) != global.extra_back_slot_id)
                                {
                                    _equippedSlotID = instance_find(o_inv_back, _ebsK);
                                    break;
                                }
                            }
                        }
                    }
                    
                    scr_guiContainerChildAdd(_equippedSlotID, id);
                    
                    if (_deactivated)
                    {
                        scr_guiLayoutOffsetUpdate(id, 0, -100000);
                        _equippedSlotID.deactivated_children = id;
                    }
                    
                    scr_guiContainerRebuild(_equippedSlotID);
                    scr_guiContainerUpdate(_equippedSlotID);
                    _foundPlace = true;
                }
                else
                {
                    with (o_inventory)
                    {
                        var _cell = scr_inventory_container_get_cell_by_index(id, _containerIndex, _cellIndex);
                        __show_debug_message(string(ds_map_find_value(other.data, "Name")) + "| CONTAINER INDEX: " + string(_containerIndex) + " CELL INDEX: " + string(_cellIndex) + " CELL: " + string(_cell));
                        
                        if (_cell != -4)
                        {
                            scr_item_attach_to_cell(other.id, _cell);
                            _foundPlace = true;
                        }
                    }
                }
                
                identified = ds_map_find_value(data, "identified");
                is_new = false;
                
                if (_is_real)
                {
                    i_index = _imageIndex;
                    charge = _charge;
                    ds_map_replace(data, "charge", charge);
                }
                
                event_perform(ev_alarm, 0);
                
                if (!slotDestroyed)
                {
                    equipped = _equipped;
                    equipped_id = equipped ? _equippedSlotID : -4;
                    is_deactivated = _deactivated;
                    
                    if (is_deactivated)
                    {
                        var _array_len = array_length(o_player.deactivated_array);
                        o_player.deactivated_array[_array_len] = id;
                        scr_itemCharSpritesInit();
                    }
                    
                    onStart_equipped = _equipped;
                    equipped_slot = _equippedSlotName;
                    
                    if (onStart_equipped)
                    {
                        if (ds_map_find_value_ext(data, "index_shift", 0))
                        {
                            i_index_shift = 0;
                            scr_item_helm_toggle_visor(id, false);
                        }
                        
                        scr_itemCharSpritesInit();
                        equipped = true;
                        equipped_id = equipped ? _equippedSlotID : -4;
                        onStart_equipped = false;
                        
                        if (object_is(object_index, 5273) || object_is(object_index, 5034))
                        {
                            with (equipped_id)
                                slot = other.slot;
                        }
                    }
                    
                    event_user(1);
                    
                    if (!_is_real)
                        scr_inventory_get_weapon_number(_idName);
                    
                    if (!_foundPlace)
                    {
                        forced_drop = true;
                        event_user(15);
                    }
                }
            }
        }
    }
}
