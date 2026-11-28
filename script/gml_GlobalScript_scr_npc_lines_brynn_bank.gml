function scr_npc_banker_check_dialogue()
{
    return scr_dialogue_complete("serviceBank00");
}

function scr_npc_banker_uncheck_dialogue()
{
    return !scr_dialogue_complete("serviceBank00");
}

function scr_npc_banker_check_reputation()
{
    var _tier_key = "N/A";
    
    with (o_npc_banker01)
        _tier_key = scr_globaltile_reputation_get_tier(village_xy[0], village_xy[1]);
    
    return _tier_key != "hatred";
}

function scr_npc_banker_check_reputation_hatred()
{
    var _tier_key = "N/A";
    
    with (o_npc_banker01)
        _tier_key = scr_globaltile_reputation_get_tier(village_xy[0], village_xy[1]);
    
    return _tier_key == "hatred";
}

function scr_npc_banker_check_bill()
{
    return scr_dialogue_complete("serviceBank00") && scr_npc_banker_check_reputation();
}

function scr_npc_banker_check_gold(arg0)
{
    scr_gold_count();
    var _check_bill = false;
    
    if (arg0 == 2000)
        _check_bill = false;
    
    if (o_player.gold >= arg0)
        return true;
    
    return false;
}

function scr_npc_banker_uncheck_gold(arg0)
{
    scr_gold_count();
    var _check_bill = false;
    
    if (arg0 == 2000)
        _check_bill = false;
    
    if (o_player.gold < arg0)
        return true;
    
    return false;
}

function scr_npc_banker_check_cash()
{
    if (scr_npc_banker_check_bill() && instance_exists(o_inv_exchange_bill))
        return true;
}

function scr_npc_banker_check_vault()
{
    if (scr_npc_banker_check_bill() && !scr_globaltile_get("vault_is_open"))
        return true;
}

function scr_npc_banker_give_bill()
{
    scr_gold_write_off(10000, -4, false);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(1152);
    
    scr_close_dialog();
}

function scr_npc_banker_give_room()
{
    scr_gold_write_off(2000, -4, false);
    scr_characterGoldSpend("spentDialogues", 2000);
    scr_globaltile_set("vault_is_open", true);
    
    if (global.bankpurse_freewithvault)
    {
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
            scr_inventory_add_item(9683);
    }
    
    with (206099)
    {
        is_crime_door = false;
        is_lock = false;
    }
}

function scr_npc_banker_give_cash()
{
    var _bill = -4;
    var _cash = 10000;
    
    with (o_inv_exchange_bill)
    {
        if (stack <= _cash)
        {
            _cash = stack;
            _bill = id;
        }
    }
    
    if (_bill)
    {
        with (_bill)
            instance_destroy();
    }
    else
    {
        var _is_find = false;
        
        with (c_inv_moneybag)
        {
            var _loot_list = ds_map_find_value(data, "lootList");
            var _loot_size = ds_list_size(_loot_list);
            var i = 0;
            
            while (i < _loot_size)
            {
                var _loot = ds_list_find_value(_loot_list, i);
                
                if (ds_list_find_value(_loot, 0) == "o_inv_exchange_bill")
                {
                    _cash = ds_list_find_value(_loot, 6);
                    _loot = __dsDebuggerListDestroy(_loot);
                    ds_list_delete(_loot_list, i);
                    _is_find = true;
                    break;
                }
                else
                {
                    i++;
                }
            }
            
            if (_is_find)
            {
            }
        }
    }
    
    with (scr_inventory_add_item(4776, 4748, _cash))
    {
        ds_map_replace(data, "is_execute", true);
        scr_inventory_stack(owner);
    }
    
    scr_gold_count();
}

function scr_npc_banker_check_old_coins()
{
    var _count = 0;
    var _base_price = ds_map_find_value(ds_map_find_value(global.consum_stat_data, "old_coin"), "Price");
    var _total_price = 0;
    
    with (o_inv_old_coin)
    {
        _count += stack;
        _total_price += (_base_price * stack);
    }
    
    var _item_array = [];
    
    with (c_inv_moneybag)
    {
        var _loot_list = ds_map_find_value(data, "lootList");
        _item_array = scr_search_item_stack(_loot_list, "o_inv_old_coin", _item_array);
    }
    
    var _item_array_size = array_length(_item_array);
    
    for (var i = 0; i < _item_array_size; i++)
    {
        var _stack = _item_array[i];
        _count += _stack;
        _total_price += (_base_price * _stack);
    }
    
    if (_count == 0)
        return false;
    
    gml_Script_scr_dialogue_set_text_variable("exchangeBank_pc", "count", _count);
    gml_Script_scr_dialogue_set_text_variable("exchangeBank00", "price", _total_price);
    gml_Script_scr_dialogue_variable_set("ExchangeAmount", _total_price);
    gml_Script_scr_dialogue_variable_set("count", _count);
    return true;
}

function scr_npc_banker_give_old_coins_exchange_reward()
{
    var _amount = gml_Script_scr_dialogue_variable_get("ExchangeAmount");
    var _count = gml_Script_scr_dialogue_variable_get("count");
    
    if (!is_numeric(_amount))
        exit;
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        if (_amount > 1750)
        {
            var _stack_limitv = 5000;
            
            if (_amount <= _stack_limitv)
            {
                with (scr_inventory_add_item(9683))
                    scr_container_add_gold(_amount);
            }
            else
            {
                var _cell_stackv = _amount div _stack_limitv;
                
                repeat (_cell_stackv)
                {
                    with (scr_inventory_add_item(9683))
                        scr_container_add_gold(_stack_limitv);
                }
                
                var _goldv = _amount % _stack_limitv;
                
                if (_goldv > 0)
                {
                    if (_goldv > 2000)
                    {
                        with (scr_inventory_add_item(9683))
                            scr_container_add_gold(_goldv);
                    }
                    else
                    {
                        _amount = _goldv;
                        
                        if (_amount > 100)
                        {
                            var _stack_limitp = 2000;
                            
                            if (_amount <= _stack_limitp)
                            {
                                with (scr_inventory_add_item(4774))
                                    scr_container_add_gold(_amount);
                            }
                            else
                            {
                                var _cell_stackp = _amount div _stack_limitp;
                                
                                repeat (_cell_stackp)
                                {
                                    with (scr_inventory_add_item(4774))
                                        scr_container_add_gold(_stack_limitp);
                                }
                                
                                var _goldp = _amount % _stack_limitp;
                                
                                if (_goldp > 0)
                                {
                                    if (_goldp > 100)
                                    {
                                        with (scr_inventory_add_item(4774))
                                            scr_container_add_gold(_goldp);
                                    }
                                    else
                                    {
                                        with (scr_inventory_add_item(4776))
                                            stack = _goldp;
                                    }
                                }
                            }
                        }
                        else
                        {
                            with (scr_inventory_add_item(4776))
                                stack = _amount;
                        }
                    }
                }
            }
        }
        else if (_amount > 100)
        {
            var _stack_limit = 2000;
            
            if (_amount <= _stack_limit)
            {
                with (scr_inventory_add_item(4774))
                    scr_container_add_gold(_amount);
            }
            else
            {
                var _cell_stack = _amount div _stack_limit;
                
                repeat (_cell_stack)
                {
                    with (scr_inventory_add_item(4774))
                        scr_container_add_gold(_stack_limit);
                }
                
                var _gold = _amount % _stack_limit;
                
                if (_gold > 0)
                {
                    if (_gold > 100)
                    {
                        with (scr_inventory_add_item(4774))
                            scr_container_add_gold(_gold);
                    }
                    else
                    {
                        scr_inventory_add_item(4776, id, _gold);
                    }
                }
            }
        }
        else
        {
            scr_inventory_add_item(4776, id, _amount);
        }
    }
    
    scr_delete_item(3353, true, -4, _count);
}
