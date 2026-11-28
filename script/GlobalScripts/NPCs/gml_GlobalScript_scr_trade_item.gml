function scr_trade_item(arg0, arg1, arg2, arg3 = true)
{
    if (!instance_exists(arg2))
        return 0;
    
    if (arg2.object_index == o_inv_gold)
        return 0;
    
    if (!instance_exists(o_player))
        return 0;
    
    var _bounty_transaction = gml_Script_scr_bounty_shop_is_open();
    
    if (_bounty_transaction)
    {
        if (arg0 == 4749 && arg2.object_index == o_inv_exchange_bill)
            return 0;
        
        gml_Script_scr_bounty_shop_update_special_price(arg2);
        scr_gold_count();
    }
    
    var _bounty_transaction_price = arg2.price;
    var _gold_count = o_trade_inventory.owner.gold;
    var _target_inventory_array = -1;
    var _target_is_trader = arg0 == 4749;
    
    if (!_target_is_trader)
    {
        _gold_count = o_player.all_money;
        _target_inventory_array = scr_inventory_get_right_all();
    }
    else
    {
        _target_inventory_array = [o_trade_inventory.id];
    }
    
    with (arg2)
    {
        if (price <= _gold_count)
        {
            if (arg3)
            {
                var _item_is_add = false;
                scr_item_select(false);
                var _lenght = array_length(_target_inventory_array);
                var _i = 0;
                
                while (_i < _lenght)
                {
                    var _current_inventory = _target_inventory_array[_i];
                    
                    if (!_current_inventory.active)
                    {
                        _i++;
                    }
                    else if (!_target_is_trader && scr_inventory_get_cell_free(_current_inventory) == -4)
                    {
                        _i++;
                    }
                    else if (!scr_can_replace_item(id, _current_inventory, true))
                    {
                        _i++;
                    }
                    else if (!scr_inventory_add(_current_inventory))
                    {
                        if (!_target_is_trader)
                        {
                            if (can_equip)
                            {
                                var _can_equip = false;
                                
                                with (o_inv_weapon_slot)
                                {
                                    if (image_xscale > 0 && slot == other.slot && !is_lock && !wound_block && children < 0)
                                        _can_equip = true;
                                }
                                
                                if (_can_equip)
                                {
                                    _item_is_add = true;
                                    event_user(5);
                                    break;
                                }
                                else
                                {
                                    _i++;
                                }
                            }
                            else
                            {
                                _i++;
                            }
                        }
                        else
                        {
                            scr_inventory_container_cells_add(arg0, scr_inventory_get_container_by_index(arg0, 0), 5, true);
                            scr_inventory_add(arg0);
                            _item_is_add = true;
                            break;
                        }
                    }
                    else
                    {
                        _item_is_add = true;
                        break;
                    }
                }
                
                if (_item_is_add)
                {
                    scr_inv_atr_set("HasOwner", UnknownEnum.Value_0);
                    
                    if (instance_exists(o_stash_inventory) && scr_caravanPositionGetDistance() > 0)
                    {
                        scr_inv_atr_set("delivery_time", scr_timeGetTimestamp());
                        scr_caravanDeliverySet(scr_globaltile_get("Owner"));
                    }
                    
                    scr_item_placed();
                    
                    if (_target_is_trader)
                        audio_play_sound(snd_gui_item_sale, 4, 0);
                    
                    if (!audio_is_playing(drop_gui_sound))
                        audio_play_sound(drop_gui_sound, 4, 0);
                }
                else
                {
                    return 0;
                }
            }
            else if (instance_exists(o_stash_inventory) && scr_caravanPositionGetDistance() > 0)
            {
                scr_inv_atr_set("delivery_time", scr_timeGetTimestamp());
                scr_caravanDeliverySet(scr_globaltile_get("Owner"));
            }
            
            if (_bounty_transaction)
                price = _bounty_transaction_price;
            
            var gold_left = price;
            var gold_exist = false;
            
            if (arg1 == 4749)
            {
                with (o_inv_moneybag_trade)
                {
                    scr_container_add_gold(gold_left);
                    gold_left = 0;
                }
            }
            
            if (gold_left > 0 && price > 0)
            {
                with (scr_inventory_add_item(4776, 4748, gold_left, true, -4, false))
                {
                    if (!scr_inventory_stack(o_inventory.id))
                    {
                        forced_drop = true;
                        event_user(15);
                    }
                }
            }
            
            var _is_weapon = ds_list_find_index(category, "weapon") >= 0;
            var _is_armor = ds_list_find_index(category, "armor") >= 0;
            var _is_medicine = ds_list_find_index(category, "medicine") >= 0;
            var _is_tool = ds_list_find_index(category, "tool") >= 0;
            var _is_trap = ds_list_find_index(category, "trap") >= 0;
            var _is_ammo = ds_list_find_index(category, "ammo") >= 0;
            var _is_food = ds_list_find_index(category, "food") >= 0;
            var _is_beverage = ds_list_find_index(category, "beverage");
            var _is_alcohol = ds_list_find_index(category, "alcohol") >= 0;
            var _is_drug = ds_list_find_index(category, "drug") >= 0;
            var _is_commodity = ds_list_find_index(category, "commodity") >= 0;
            var _category = "";
            
            if (arg1 == 4748)
            {
                scr_characterStatsUpdateAdd("incomeTrade", price);
                scr_characterStatsUpdateAdd("income", price);
                
                if (_is_commodity)
                {
                    achivmentTravellingSalesmanSolution(object_get_name(object_index), price);
                    
                    if (scr_caravanUpgradeIsOpen("Trade"))
                    {
                        var _ownerLocation = scr_glmap_getLocation(o_trade_inventory.owner.town);
                        var _x = _ownerLocation.x;
                        var _y = _ownerLocation.y;
                        var _reputation = 5;
                        
                        if (scr_globaltile_situation_exists_type("negative", _x, _y))
                            _reputation = 15;
                        
                        _reputation *= (price / 100);
                        _reputation = scr_globaltile_reputation_calc(_reputation);
                        scr_globaltile_reputation_update(_reputation, _x, _y);
                        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("trade", _reputation), _x, _y);
                    }
                }
                
                if (_is_weapon)
                {
                    _category = "Weapon_Demand";
                }
                else if (_is_armor)
                {
                    _category = "Armor_Demand";
                }
                else if (_is_food)
                {
                    _category = "Food_Demand";
                }
                else if (_is_medicine)
                {
                    _category = "Medicine_Demand";
                }
                else if (_is_alcohol)
                {
                    _category = "Alcohol_Demand";
                }
                else if (_is_tool)
                {
                    _category = "Tool_Demand";
                }
                else if (_is_commodity)
                {
                    _category = "Commodity_Demand";
                    
                    switch (object_index)
                    {
                        case o_inv_comm_wheat:
                            _category = "Wheat_Demand";
                            break;
                        
                        case o_inv_comm_salt:
                            _category = "Salt_Demand";
                            break;
                        
                        case o_inv_comm_timber:
                            _category = "Timber_Demand";
                            break;
                        
                        case o_inv_comm_coal:
                            _category = "Coal_Demand";
                            break;
                        
                        case o_inv_comm_ale:
                            _category = "Ale_Demand";
                            break;
                        
                        case o_inv_comm_wine:
                            _category = "Wine_Demand";
                            break;
                        
                        case o_inv_comm_cider:
                            _category = "Cider_Demand";
                            break;
                    }
                    
                    scr_characterStatsUpdateAdd("incomeCommodities", price);
                }
                
                if (_category != "")
                    scr_settlementSupplyDemandAddPrice(_category, price);
            }
            else
            {
                var _object_name = object_get_name(object_index);
                var _check_value = object_index;
                
                if (_check_value == 4769)
                {
                    _object_name = ds_map_find_value(data, "idName");
                    _check_value = _object_name;
                }
                
                with (o_trade_inventory.owner)
                {
                    if (ds_list_find_index(singular_stock_list, _check_value) != -1)
                    {
                        var _singular_stock_save_list = scr_npc_get_global_info("singular_stock");
                        ds_list_add(_singular_stock_save_list, _object_name);
                    }
                }
                
                if (_is_weapon || _is_armor)
                {
                    scr_characterStatsUpdateAdd("spentEquipment", price);
                    
                    if (_is_weapon)
                        _category = "Weapon_Supply";
                    else
                        _category = "Armor_Supply";
                }
                else if (_is_tool || _is_trap || _is_ammo)
                {
                    scr_characterStatsUpdateAdd("spentConsumables", price);
                    
                    if (_is_tool)
                        _category = "Tool_Supply";
                }
                else if (_is_medicine)
                {
                    scr_characterStatsUpdateAdd("spentMedicine", price);
                    _category = "Medicine_Supply";
                }
                else if (_is_food)
                {
                    scr_characterStatsUpdateAdd("spentFood", price);
                    _category = "Food_Supply";
                }
                else if (_is_beverage || _is_alcohol)
                {
                    scr_characterStatsUpdateAdd("spentDrinks", price);
                    
                    if (_is_alcohol)
                        _category = "Alcohol_Supply";
                }
                else if (_is_drug)
                {
                    scr_characterStatsUpdateAdd("spentDrugs", price);
                }
                else if (_is_commodity)
                {
                    _category = "Commodity_Supply";
                    
                    switch (object_index)
                    {
                        case o_inv_comm_wheat:
                            _category = "Wheat_Supply";
                            break;
                        
                        case o_inv_comm_salt:
                            _category = "Salt_Supply";
                            break;
                        
                        case o_inv_comm_timber:
                            _category = "Timber_Supply";
                            break;
                        
                        case o_inv_comm_coal:
                            _category = "Coal_Supply";
                            break;
                        
                        case o_inv_comm_ale:
                            _category = "Ale_Supply";
                            break;
                        
                        case o_inv_comm_wine:
                            _category = "Wine_Supply";
                            break;
                        
                        case o_inv_comm_cider:
                            _category = "Cider_Supply";
                            break;
                    }
                    
                    scr_characterStatsUpdateAdd("spentCommodities", price);
                }
                else if (object_index == o_inv_bottle)
                {
                    scr_characterStatsUpdateAdd("spentPotions", price);
                }
                
                scr_characterStatsUpdateAdd("spent", price);
                
                if (_category != "")
                    scr_settlementSupplyDemandAddPrice(_category, price);
            }
            
            scr_gold_write_off(price, arg1.id, !_bounty_transaction || !_target_is_trader, false, _bounty_transaction ? id : -4);
        }
    }
    
    if (_bounty_transaction && instance_exists(arg2))
        gml_Script_scr_bounty_shop_update_special_price(arg2);
    
    if (instance_exists(o_inv_moneybag_trade))
        o_trade_inventory.owner.gold = ds_map_find_value(o_inv_moneybag_trade.data, "Stack");
    
    scr_gold_count();
    
    if (arg0 == 4749)
    {
        with (arg0)
            event_user(1);
    }
    
    with (o_trade_inventory)
    {
        if (category == "all" || arg0 == 4749)
            event_user(5);
    }
}

function scr_settlementSupplyDemandAddPrice(arg0, arg1)
{
    var _owner = o_trade_inventory.owner;
    
    if (instance_exists(_owner) && variable_instance_exists(_owner, "data") && ds_map_find_value_ext(_owner.data, "idName", "") == "bounty_shop_contract")
        exit;
    
    var _economic_data = scr_globaltile_get("economic_data", _owner.village_xy[0], _owner.village_xy[1]);
    
    if (ds_exists(_economic_data, ds_type_map))
    {
        var _supply_demand_data_price = ds_map_find_value(_economic_data, "supply_demand_data_price");
        var _current_category_value = ds_map_find_value_ext(_supply_demand_data_price, arg0, 0);
        var _category_value = _current_category_value + arg1;
        ds_map_replace(_supply_demand_data_price, arg0, _category_value);
    }
}

function scr_settlementSupplyDemandAdd(arg0, arg1, arg2)
{
    var _settlement_location = scr_glmap_getOwnerLocation(arg1, arg2);
    var _settlement = _settlement_location.name;
    var _supply_demand_data = ds_map_find_value(arg0, "supply_demand_data");
    var _supply_demand_data_price = ds_map_find_value(arg0, "supply_demand_data_price");
    var _supply_demand_data_size = ds_map_size(_supply_demand_data);
    var _category = ds_map_find_first(_supply_demand_data);
    
    for (var i = 0; i < _supply_demand_data_size; i++)
    {
        var _current_category_value = ds_map_find_value_ext(_supply_demand_data, _category, 0);
        
        if (_current_category_value > 0)
            _current_category_value -= 0.1;
        else if (_current_category_value < 0)
            _current_category_value += 0.1;
        
        ds_map_replace(_supply_demand_data, _category, _current_category_value);
        _category = ds_map_find_next(_supply_demand_data, _category);
    }
    
    var _supply_demand_data_price_size = ds_map_size(_supply_demand_data_price);
    _category = ds_map_find_first(_supply_demand_data_price);
    
    for (var i = 0; i < _supply_demand_data_price_size; i++)
    {
        var _cat_supply_demand_koef = scr_real(ds_map_find_value(ds_map_find_value(global.supply_demand_coef, _category), _settlement));
        var _price = ds_map_find_value_ext(_supply_demand_data_price, _category, 0);
        var _current_category_value = ds_map_find_value_ext(_supply_demand_data, _category, 0);
        
        if (is_nan(_current_category_value))
            _current_category_value = 0;
        
        var _category_value;
        
        if (string_count("Supply", _category))
            _category_value = clamp(_current_category_value + ((_price / _cat_supply_demand_koef) * 0.01), -0.5, 0.5);
        else
            _category_value = clamp(_current_category_value - ((_price / _cat_supply_demand_koef) * 0.01), -0.5, 0.5);
        
        ds_map_replace(_supply_demand_data, _category, _category_value);
        _category = ds_map_find_next(_supply_demand_data_price, _category);
    }
    
    __dsDebuggerMapClear(_supply_demand_data_price);
}

enum UnknownEnum
{
    Value_0
}
