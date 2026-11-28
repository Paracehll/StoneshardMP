var container = o_inventory.id;
var _is_add = false;
var loot = 4100;
var _colorsNamesArray = false;
var _colorsNamesArrayIndex = 0;
var _resourcefulness_is_open = scr_passive_skill_is_open(6750, 5376);
var _is_gold_add = false;

if (loot_target)
{
    loot = loot_target;
    
    with (loot_target)
        mask_index = sprite_index;
}

with (loot)
{
    var _can_select = false;
    
    if (!global.inv_select)
        _can_select = true;
    else
        break;
    
    if (object_index != o_coin)
    {
        if (place_meeting(x, y, o_buffer_target))
        {
            if (object_index == o_loot_bone_cradle)
            {
                if (instance_exists(animation))
                {
                    with (o_player)
                        scr_random_speech("barrierCradle", 100, id);
                    
                    continue;
                }
                else if (scr_quest_get_started("questManticore"))
                {
                    scr_quest_set_progress("questManticore", "questManticore_TakeCradle", 1);
                    scr_quest_set_progress("questManticore", "questManticore_BringCradle", 0);
                }
            }
            else if (object_index == o_loot_key_mill)
            {
                if (scr_quest_get_active("MillersLostKey") && scr_quest_get_progress("MillersLostKey", "MillersLostKey_ReturnKey") == -1)
                {
                    scr_quest_set_progress("MillersLostKey", "MillersLostKey_FindKey", 1);
                    scr_quest_set_progress("MillersLostKey", "MillersLostKey_ReturnKey", 0);
                }
            }
            
            if (instance_exists(container))
            {
                if (object_is_ancestor(object_index, o_mushroomGrow) && scr_globaltile_situation_exists("pest"))
                {
                    if (scr_chance_value(50))
                    {
                        var _rot_object_name = object_get_name(inv_object) + "_rot";
                        var _rot_object = __asset_get_index(_rot_object_name);
                        
                        if (_rot_object)
                            inv_object = _rot_object;
                    }
                }
                
                with (scr_guiCreateInteractive(container, inv_object))
                {
                    owner = container;
                    var _is_torches = false;
                    
                    if (!object_is_ancestor(other.object_index, o_abstractGrow))
                    {
                        i_index = other.i_index;
                        is_new = false;
                        data = __dsDebuggerMapDestroy(data);
                        data = ds_map_clone(other.data);
                        _is_torches = object_is_ancestor(object_index, o_inv_torches);
                    }
                    
                    if (object_is_ancestor(other.object_index, o_stickGrow))
                    {
                        ds_map_set(data, "Colour", 16777215);
                        i_index = other.inv_index;
                    }
                    else if (object_is_ancestor(other.object_index, o_abstractGrow) && !object_is_ancestor(other.object_index, o_mushroomGrow))
                    {
                        scr_characterStatsUpdateAdd("collectedHerbs", 1);
                        scr_characterStatsTypesUse("collectedHerbsTypes", "collectedHerbsTypes");
                    }
                    
                    if (can_stack || stack > 1)
                        stack = other.stack;
                    
                    event_user(2);
                    scr_item_set_stollen(true);
                    
                    if (_is_torches)
                        ds_map_delete(data, "Timestamp");
                    
                    event_perform(ev_alarm, 0);
                    _is_add = false;
                    var _has_owner = scr_inv_atr("HasOwner");
                    
                    if (can_stack && (_has_owner != UnknownEnum.Value_1 && _has_owner != UnknownEnum.Value_2))
                    {
                        if (scr_inventory_stack(owner))
                        {
                            _is_add = true;
                            
                            if (object_index == o_inv_gold)
                                _is_gold_add = true;
                        }
                    }
                    else if (scr_backpack_is_empty(id, owner))
                    {
                        if (_is_torches)
                        {
                            scr_torch_try_to_equip(id);
                            _is_add = equipped || scr_inventory_add(owner);
                            
                            if (!equipped)
                                scr_torch_off();
                        }
                        else if (scr_inventory_add(owner))
                        {
                            _is_add = true;
                        }
                    }
                    
                    if (!_is_add)
                    {
                        if (_can_select && !instance_exists(o_dialogue))
                        {
                            alarm[1] = 1;
                            scr_item_select(true);
                            
                            with (o_inventory)
                            {
                                if (!active)
                                    event_user(0);
                            }
                            
                            if (!global.resolutionHigh)
                                scr_characterMenuClose(true);
                            
                            _is_add = true;
                            
                            if (object_index == o_inv_gold)
                                _is_gold_add = true;
                        }
                        else
                        {
                            forced_drop = true;
                            event_user(15);
                        }
                    }
                    
                    if (!select)
                    {
                        if (audio_is_playing(drop_gui_sound))
                            audio_stop_sound(drop_gui_sound);
                        
                        audio_play_sound(drop_gui_sound, 4, 0);
                    }
                    else
                    {
                        audio_play_sound(pickup_sound, 4, 0);
                    }
                }
            }
            
            if (_is_add)
            {
                _colorsNamesArray[_colorsNamesArrayIndex][0] = scr_actionsLogGetItemColorTag(scr_loot_color(id));
                _colorsNamesArray[_colorsNamesArrayIndex][1] = scr_loot_name(id);
                _colorsNamesArrayIndex++;
            }
            
            if (_resourcefulness_is_open && object_is_ancestor(object_index, o_abstractGrow) && !object_is_ancestor(object_index, o_stickGrow) && !object_is(object_index, 8062) && scr_chance_value(33))
            {
                with (scr_inventory_add_item(inv_object, o_inventory.id))
                {
                    if (can_stack)
                        stack = 1;
                    
                    if (!forced_drop)
                    {
                        _colorsNamesArray[_colorsNamesArrayIndex][0] = scr_actionsLogGetItemColorTag(scr_loot_color(id));
                        _colorsNamesArray[_colorsNamesArrayIndex][1] = scr_loot_name(id);
                        _colorsNamesArrayIndex++;
                    }
                }
            }
            
            instance_destroy();
        }
    }
}

if (_is_gold_add)
{
    with (o_inv_gold)
        scr_characterGoldIncome();
    
    with (o_inv_bag_parent)
    {
        if (instance_exists(owner) && owner.object_index == o_inventory)
        {
            var _list = ds_map_find_value(data, "lootList");
            
            if (!__is_undefined(_list))
            {
                var _size = ds_list_size(_list);
                
                for (var i = 0; i < _size; i++)
                {
                    var _loot = ds_list_find_value(_list, i);
                    var _loot_id = ds_list_find_value(_loot, 0);
                    
                    if (_loot_id == "o_inv_gold")
                    {
                        var _loot_data = ds_list_find_value(_loot, 1);
                        var _stack = ds_list_find_value(_loot, 6);
                        scr_characterGoldIncomeBag(_stack, _loot_data);
                    }
                }
            }
        }
    }
}

if (is_array(_colorsNamesArray))
    scr_actionsLogItems("playerPickupItems", [scr_actionsLogGetName(5376)], _colorsNamesArray);

scr_allturn();

with (o_buffer_target)
    instance_destroy();

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
