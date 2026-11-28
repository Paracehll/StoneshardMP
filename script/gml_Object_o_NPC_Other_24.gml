if (global.inv_select)
    exit;

var _npc_id = id;

if (!instance_exists(o_trade_inventory) && !instance_exists(o_ingame_menu_button))
{
    if (is_sleeping)
    {
        event_user(7);
        state = "idle";
        scr_update_FSM_NPC();
    }
    
    scr_actionsLog("npcTrade", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
    
    if (idle_state)
    {
        var _prev_state = state;
        state = "idle";
        scr_update_FSM_NPC();
        scr_setside(5376);
        state = _prev_state;
    }
    
    with (o_player)
    {
        scr_setside(other.id);
        context_target_id = -4;
    }
    
    interract_event = 13;
    voice_kd = 20;
    var _contentList = scr_npc_get_global_info("trade_list");
    var _is_restock = scr_npc_get_global_info("is_restock");
    var _is_restock_gold = scr_npc_get_global_info("is_restock_gold");
    is_dialog = true;
    scr_characterStatsNpcType();
    
    if (instance_is_array(_npc_id, global.__psy_sanity_life_trade_npc))
    {
        if (scr_psy_get("SanityNPCTradeTime") == 0)
        {
            scr_psy_change("SanityLifestyle", 1 * scr_psy_get("LifestyleSanityCoef", false, 1), "npc_trade_dialogue");
            scr_psy_set("SanityNPCTradeTime", 1);
        }
    }
    
    with (scr_guiCreateContainer(global.guiBaseContainerSideLeft, 4749))
    {
        owner = other.id;
        owner.gold = 0;
        event_user(0);
        var _contentListSize = ds_list_size(_contentList);
        
        if (_contentListSize > 0)
        {
            scr_loadContainerContent(_contentList, 4749, -4, id, true, false);
            
            if (instance_exists(o_inv_moneybag_trade))
            {
                var _trader_gold = ds_map_find_value_ext(o_inv_moneybag_trade.data, "Stack", 0);
                o_trade_inventory.owner.gold = _trader_gold;
                
                with (o_inv_moneybag_trade)
                    scr_item_destroy(id, false);
                
                with (scr_inventory_add_item(4499))
                    scr_container_add_gold(_trader_gold);
            }
        }
        
        random_set_seed(scr_globaltile_seed_get("Trade_Seed") + real(other.object_index) + other.xstart + other.ystart);
        
        with (owner)
        {
            scr_trade_parametrs_update();
            event_user(9);
        }
        
        if (_is_restock)
        {
            var _free_slots = 0;
            var _is_full_restock = other.Restock_Type == "Full" || _contentListSize == 0;
            
            if (!_is_full_restock)
            {
                with (owner)
                {
                    _free_slots = scr_npc_get_global_info("item_slots_count");
                    scr_npc_set_global_info("item_slots_count", 0);
                }
            }
            
            __dsDebuggerListClear(global.item_buffer);
            var _item_slots_count = 0;
            var _loot_list = other.selling_loot_category;
            var _loot_list_size = ds_list_size(other.selling_loot_category);
            
            for (var i = 0; i < _loot_list_size; i += 2)
            {
                if (!_free_slots && !_is_full_restock)
                    break;
                
                var _stock_size = math_round(other.Stock_Size * ds_list_find_value(_loot_list, i + 1));
                
                repeat (_stock_size)
                {
                    var Material_Spec = other.Material_Spec;
                    var _sell_type = ds_list_find_value(_loot_list, i);
                    var _is_weapon = scr_is_weapon_slot(_sell_type);
                    var _is_armor = scr_is_armor_slot(_sell_type);
                    
                    if (_is_weapon || _is_armor)
                    {
                        var _category = "all";
                        var _table = "armor";
                        var _all_type = true;
                        
                        if (_is_weapon)
                        {
                            _table = "weapon";
                        }
                        else if (_sell_type == "jewelry")
                        {
                            _category = scr_loot_jewel();
                            _all_type = false;
                        }
                        
                        if (_sell_type != "weapon" && _sell_type != "armor" && _sell_type != "jewelry")
                        {
                            _category = _sell_type;
                            _all_type = false;
                        }
                        
                        var _item_quality = UnknownEnum.Value_1;
                        
                        if (scr_chance_value(other.Equipment_Uncommon_Chance))
                            _item_quality = UnknownEnum.Value_2;
                        
                        if (scr_chance_value(other.Equipment_Rare_Chance))
                            _item_quality = UnknownEnum.Value_3;
                        
                        var _weapon_id = scr_inventory_add_weapon(scr_find_weapon_params(other.Equipment_Tier_Min, other.Equipment_Tier_Max, _category, Material_Spec, other.trade_tags, true, _table, _all_type), _item_quality, true, true, true, true);
                        
                        if (_weapon_id != -4)
                        {
                            with (_weapon_id)
                            {
                                var _durability = irandom_range(other.owner.Durability_Range_Min, other.owner.Durability_Range_Max) / 100;
                                ds_map_replace(data, "Duration", ds_map_find_value(data, "MaxDuration") * _durability);
                            }
                            
                            _free_slots--;
                        }
                    }
                    else
                    {
                        var _consum_id = scr_inventory_add_consum_category(_sell_type, other.trade_tags);
                        
                        if (_consum_id)
                            _free_slots--;
                    }
                    
                    if (!_free_slots && !_is_full_restock)
                        break;
                }
            }
            
            _loot_list = other.selling_loot_object;
            _loot_list_size = ds_list_size(_loot_list);
            
            for (var i = 0; i < _loot_list_size; i += 2)
            {
                var _item = ds_list_find_value(_loot_list, i);
                var _stock_size = math_round(other.Stock_Size * ds_list_find_value(_loot_list, i + 1));
                
                if (!_free_slots && !_is_full_restock)
                    break;
                
                repeat (_stock_size)
                {
                    if (!is_real(_item))
                    {
                        var _item_quality = UnknownEnum.Value_1;
                        
                        if (scr_chance_value(other.Equipment_Uncommon_Chance))
                            _item_quality = UnknownEnum.Value_2;
                        
                        if (scr_chance_value(other.Equipment_Rare_Chance))
                            _item_quality = UnknownEnum.Value_3;
                        
                        with (scr_inventory_add_weapon(_item, _item_quality, true, true, true, true))
                        {
                            var _durability = irandom_range(other.owner.Durability_Range_Min, other.owner.Durability_Range_Max) / 100;
                            ds_map_replace(data, "Duration", ds_map_find_value(data, "MaxDuration") * _durability);
                            _free_slots--;
                        }
                    }
                    else
                    {
                        with (scr_inventory_add_item(_item))
                        {
                            identified = true;
                            _free_slots--;
                        }
                    }
                    
                    if (!_free_slots && !_is_full_restock)
                        break;
                }
            }
            
            _loot_list = other.selling_loot_object_persistence;
            _size = ds_list_size(_loot_list);
            
            for (var i = 0; i < _size; i += 2)
            {
                if (!_free_slots && !_is_full_restock)
                    break;
                
                var _item = ds_list_find_value(_loot_list, i);
                
                repeat (ds_list_find_value(_loot_list, i + 1))
                {
                    if (!is_real(_item))
                    {
                        with (scr_inventory_add_weapon(_item, UnknownEnum.Value_1))
                        {
                            var _durability = irandom_range(other.owner.Durability_Range_Min, other.owner.Durability_Range_Max) / 100;
                            ds_map_replace(data, "Duration", ds_map_find_value(data, "MaxDuration") * _durability);
                            _free_slots--;
                        }
                    }
                    else
                    {
                        with (scr_inventory_add_item(_item))
                        {
                            identified = true;
                            _free_slots--;
                        }
                    }
                    
                    if (!_free_slots && !_is_full_restock)
                        break;
                }
            }
            
            _loot_list = other.singular_stock_list;
            _size = ds_list_size(_loot_list);
            var _singular_stock_save_list;
            
            with (other.id)
                _singular_stock_save_list = scr_npc_get_global_info("singular_stock");
            
            for (var i = 0; i < _size; i++)
            {
                if (!_free_slots && !_is_full_restock)
                    break;
                
                var _item = ds_list_find_value(_loot_list, i);
                
                if (!is_real(_item))
                {
                    if (ds_list_find_index(_singular_stock_save_list, _item) == -1)
                    {
                        with (scr_inventory_add_weapon(_item, UnknownEnum.Value_1))
                        {
                            var _durability = irandom_range(other.owner.Durability_Range_Min, other.owner.Durability_Range_Max) / 100;
                            ds_map_replace(data, "Duration", ds_map_find_value(data, "MaxDuration") * _durability);
                            _free_slots--;
                        }
                    }
                }
                else if (ds_list_find_index(_singular_stock_save_list, object_get_name(_item)) == -1)
                {
                    with (scr_inventory_add_item(_item))
                    {
                        identified = true;
                        _free_slots--;
                    }
                }
            }
        }
        
        randomize();
        
        if (_is_restock || _is_restock_gold)
        {
            var _gold = math_round(owner.Gold_Amount);
            owner.gold = _gold;
            
            with (o_inv_moneybag_trade)
                scr_item_destroy(id, false);
            
            with (scr_inventory_add_item(4499))
                scr_container_add_gold(_gold);
        }
        
        __dsDebuggerListClear(loot_list);
        event_user(1);
        event_user(5);
        var _size = ds_list_size(loot_list);
        
        for (var i = 0; i < _size; i++)
        {
            var _item = ds_list_find_value(loot_list, i);
            
            if (_item.object_index != o_inv_gold)
            {
                if (_is_restock)
                {
                    with (_item)
                        ds_map_add(data, "is_trade_item", true);
                    
                    ds_list_add(slot_list, _item);
                }
                else if (ds_map_find_value_ext(_item.data, "is_trade_item", false))
                {
                    ds_list_add(slot_list, _item);
                }
            }
        }
    }
    
    if (_is_restock)
        scr_npc_set_global_info("is_restock", false);
    
    if (_is_restock_gold)
        scr_npc_set_global_info("is_restock_gold", false);
    
    scr_camera_set_target(id);
    
    if (!instance_exists(o_dialogue))
        scr_global_turn();
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3
}
