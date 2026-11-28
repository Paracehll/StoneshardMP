function scr_loot_from_tables(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_loot_from_tables"))
    {
        if (global.__smh_scr_loot_from_tables)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_loot_from_tables", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg0 == undefined)
        arg0 = "";
    
    if (arg1 == undefined)
        arg1 = 0;
    
    if (arg2 == undefined)
        arg2 = false;
    
    if (arg0 == "")
    {
        scr_loot_default();
        return 0;
    }
    
    var _location_tier = arg1;
    
    if (_location_tier == 0)
    {
        if (global.floor_counter == 0)
            _location_tier = scr_globaltile_generation_get("spawnTier", global.playerGridX, global.playerGridY, 1);
        else
            _location_tier = scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1);
    }
    
    var _id = arg0 + string(_location_tier);
    var _drop_data = ds_map_find_value(global.drop_table, _id);
    
    if (__is_undefined(_drop_data))
    {
        _id = arg0;
        _drop_data = ds_map_find_value(global.drop_table, _id);
    }
    
    var _consum_count = 9;
    var _equip_count = 5;
    var _item_tier = ds_map_find_value(_drop_data, "tierMod");
    var _tier_array = [];
    
    if (_item_tier == "")
    {
        array_push(_tier_array, 1, _location_tier);
    }
    else if (string_count(",", _item_tier) == 0)
    {
        _item_tier = string_to_real(_item_tier);
        array_push(_tier_array, _item_tier, _item_tier);
    }
    else
    {
        _item_tier = string_split_custom(_item_tier, ",");
        var _array_length = array_length(_item_tier);
        
        if (_array_length == 2)
            array_push(_tier_array, string_to_real(_item_tier[0]), string_to_real(_item_tier[1]));
        else if (_array_length == 3)
            array_push(_tier_array, string_to_real(_item_tier[0]), string_to_real(_item_tier[2]));
    }
    
    for (var i = 1; i <= _consum_count; i++)
    {
        var _slot_key = "slot" + string(i);
        var _slot = ds_map_find_value(_drop_data, _slot_key);
        
        if (_slot == "")
            continue;
        
        var _slot_drop_chance = string_to_real(ds_map_find_value(_drop_data, _slot_key + "_chance"));
        var _slot_tags = ds_map_find_value(_drop_data, _slot_key + "_tags");
        var _slot_count = ds_map_find_value(_drop_data, _slot_key + "_count");
        
        if (scr_chance_value(_slot_drop_chance))
        {
            if (_slot_count == "")
            {
                _slot_count = 1;
            }
            else
            {
                var _slot_count_array = string_split_custom(_slot_count, ",");
                
                if (array_length(_slot_count_array) == 2)
                    _slot_count = irandom_range(string_to_real(_slot_count_array[0]), string_to_real(_slot_count_array[1]));
                else
                    _slot_count = string_to_real(_slot_count_array[0]);
                
                _slot_count = max(_slot_count, 1);
            }
            
            var _item_key = ds_map_find_value(_drop_data, _slot_key);
            
            if (string_count(", ", _item_key))
            {
                var _slot_string_array = string_split_custom(_item_key, ", ");
                _item_key = _slot_string_array[irandom(array_length(_slot_string_array) - 1)];
            }
            
            var _item = __asset_get_index(_item_key);
            _item_key = string_replace(_item_key, "o_inv_", "");
            
            if (_item >= 0)
            {
                if (arg2)
                {
                    if (_item == 4776)
                        scr_money_out(_slot_count, x, y);
                    else if (_item == 3353)
                        scr_money_out(_slot_count, x, y, 1871);
                    else if (!scr_consum_check_drop_once(_item_key))
                        scr_loot(__asset_get_index("o_loot_" + _item_key), x, y, 100);
                }
                else if (__is_undefined(ds_map_find_value(global.consum_stat_data, _item_key)))
                {
                    show_message_async(_item_key);
                }
                else if (ds_map_find_value(ds_map_find_value(global.consum_stat_data, _item_key), "stack") > 0)
                {
                    scr_inventory_add_item(_item, id, _slot_count);
                }
                else
                {
                    var _isTreasure = ds_map_find_value(ds_map_find_value(global.consum_stat_data, _item_key), "Cat") == "treasure";
                    
                    repeat (_slot_count)
                        scr_inventory_add_item(_item, id, -4, true, -4, true, _isTreasure, true);
                }
            }
            else
            {
                repeat (_slot_count)
                    scr_inventory_add_consum_category(_item_key, _slot_tags, true, _tier_array, arg2, true);
            }
        }
    }
    
    for (var i = 1; i <= _equip_count; i++)
    {
        var _slot_key = "eq" + string(i);
        var _slot = ds_map_find_value(_drop_data, _slot_key);
        var _slot_drop_chance = string_to_real(ds_map_find_value(_drop_data, _slot_key + "_chance"));
        
        if (scr_chance_value(_slot_drop_chance))
        {
            var _slot_duration = ds_map_find_value(_drop_data, _slot_key + "_dur");
            var _slot_rarity = ds_map_find_value(_drop_data, _slot_key + "_rarity");
            var _slot_tags = ds_map_find_value(_drop_data, _slot_key + "_tags");
            var _item_type = "";
            var _slot_string_array = [];
            
            if (string_count(", ", _slot))
            {
                _slot_string_array = string_split_custom(_slot, ", ");
                _slot_string_array = array_shuffle(_slot_string_array);
            }
            else
            {
                _slot_string_array = [_slot];
            }
            
            var _slot_array_length = array_length(_slot_string_array);
            var _item = -4;
            
            for (var j = 0; j < _slot_array_length; j++)
            {
                _slot = _slot_string_array[j];
                var _item_script = -4;
                
                if (_slot == "weapon")
                    _item_script = scr_loot_weapon;
                else if (_slot == "armor")
                    _item_script = scr_loot_armor;
                else if (_slot == "jewelry")
                    _item_script = scr_loot_jewel;
                
                if (_item_script != -4)
                {
                    repeat (20)
                    {
                        _item_type = script_execute(_item_script);
                        _item = scr_find_weapon(_item_type, _slot_tags, _tier_array);
                        
                        if (_item != -4)
                            break;
                    }
                    
                    if (_item != -4)
                        break;
                }
                else if (scr_inventory_check_weapon_number(_slot))
                {
                    _item = _slot;
                    break;
                }
                else
                {
                    _item = scr_find_weapon(_slot, _slot_tags, _tier_array);
                    
                    if (_item != -4)
                        break;
                }
            }
            
            if (_item != -4)
            {
                var _quality = UnknownEnum.Value_1;
                _slot_rarity = string_split_custom(_slot_rarity, ", ");
                _slot_rarity = _slot_rarity[irandom(array_length(_slot_rarity) - 1)];
                
                if (_slot_rarity == "uncommon")
                    _quality = UnknownEnum.Value_2;
                else if (_slot_rarity == "rare")
                    _quality = UnknownEnum.Value_3;
                else if (_slot_rarity == "unique")
                    _quality = UnknownEnum.Value_6;
                else if (_slot_rarity == "cursed")
                    _quality = UnknownEnum.Value_5;
                
                _slot_duration = string_split_custom(_slot_duration, ",");
                
                if (array_length(_slot_duration) == 1)
                    _slot_duration = string_to_real(_slot_duration[0]);
                else
                    _slot_duration = irandom_range(string_to_real(_slot_duration[0]), string_to_real(_slot_duration[1]));
                
                if (!arg2)
                {
                    with (scr_inventory_add_weapon(_item, _quality))
                        scr_inv_atr_set("Duration", _slot_duration);
                }
                else
                {
                    with (scr_weapon_loot(_item, x, y, 100, _quality))
                        scr_inv_atr_set("Duration", _slot_duration);
                }
            }
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_5 = 5,
    Value_6
}
