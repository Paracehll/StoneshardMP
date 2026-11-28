function scr_caravanFollowerEventDarrelRepairStart()
{
    if (!instance_exists(o_npc_darrel_caravan))
    {
        print_w("No instance of `o_npc_darrel_caravan` found");
        exit;
    }
    
    var _event_duration = 10080;
    
    with (o_npc_darrel_caravan)
    {
        var _timestamp = scr_timeGetTimestamp();
        scr_npc_set_global_info("eventRepairActiveUntil", _timestamp + _event_duration);
        scr_caravanFollowerEventDarrelRepairCheck();
    }
    
    scr_dialogue_take_money(150 + (scr_atr("LVL") * 15));
}

function scr_caravanFollowerEventDarrelRepairCheck()
{
    with (o_npc_darrel_caravan)
    {
        var _event_timestamp = scr_npc_get_global_info("eventRepairActiveUntil");
        
        if (_event_timestamp >= scr_timeGetTimestamp())
            Repair_Prices -= 0.2;
    }
}

function scr_caravanFollowerEventDarrelFodderPrepare()
{
    if (!instance_exists(o_dialogue))
        exit;
    
    scr_dialogue_variable_set("PriceA", scr_caravanFollowerEventDarrelFodderCalcPrice(0.7, 300));
    scr_dialogue_variable_set("PriceB", scr_caravanFollowerEventDarrelFodderCalcPrice(0.8, 150));
    scr_dialogue_set_text_variable("oppFodderDarrelPayMore_pc", "price", scr_dialogue_variable_get("PriceA"));
    scr_dialogue_set_text_variable("oppFodderDarrelPayLess_pc", "price", scr_dialogue_variable_get("PriceB"));
}

function scr_caravanFollowerEventDarrelFodderCalcPrice(arg0, arg1)
{
    var _data = ds_map_find_value(global.consum_stat_data, "caravan_fodder");
    
    if (__is_undefined(_data))
        return 0;
    
    var _price = ds_map_find_value(_data, "Price");
    var _result = arg0 * (_price * arg1);
    return math_round(_result);
}

function scr_caravanFollowerEventDarrelFodderStart(arg0 = false)
{
    if (!instance_exists(o_npc_darrel_caravan))
    {
        print_w("No instance of `o_npc_leif_caravan` found");
        exit;
    }
    
    var _event_duration = 480;
    
    with (o_npc_darrel_caravan)
    {
        var _timestamp = scr_timeGetTimestamp();
        var _amount = arg0 ? 300 : 150;
        scr_npc_set_global_info("eventFodderActive", true);
        scr_npc_set_global_info("eventFodderTimestamp", _timestamp + _event_duration);
        scr_npc_set_global_info("eventFodderAmount", _amount);
    }
    
    var _price = arg0 ? scr_dialogue_variable_get("PriceA") : scr_dialogue_variable_get("PriceB");
    scr_dialogue_take_money(_price);
}

function scr_caravanFollowerEventDarrelFodderCheckActive()
{
    with (o_npc_darrel_caravan)
        return scr_npc_get_global_info("eventFodderActive");
    
    return false;
}

function scr_caravanFollowerEventDarrelFodderCheckComplete()
{
    with (o_npc_darrel_caravan)
    {
        if (!scr_npc_get_global_info("eventFodderActive"))
            return false;
        
        var _event_timestamp = scr_npc_get_global_info("eventFodderTimestamp");
        
        if (_event_timestamp <= scr_timeGetTimestamp())
            return true;
    }
    
    return false;
}

function scr_caravanFollowerEventDarrelReward()
{
    with (o_npc_darrel_caravan)
    {
        if (!scr_npc_get_global_info("eventFodderActive"))
            exit;
        
        var _amount = scr_npc_get_global_info("eventFodderAmount");
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            with (scr_inventory_add_item(6445))
                stack = _amount;
        }
        
        scr_caravanFollowerEventDarrelFodderDisable();
    }
}

function scr_caravanFollowerEventDarrelFodderDisable()
{
    with (o_npc_darrel_caravan)
    {
        if (!scr_npc_get_global_info("eventFodderActive"))
            exit;
        
        scr_npc_set_global_info("eventFodderActive", -4);
        scr_npc_set_global_info("eventFodderTimestamp", -4);
        scr_npc_set_global_info("eventFodderAmount", -4);
    }
}

function scr_caravanEventFollowerEventGiftFragments()
{
    with (o_npc_darrel_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            var _material = undefined;
            
            with (o_armor_slot_parent)
            {
                var _child = children;
                
                if (_child && instance_exists(_child) && _child.equipped)
                {
                    var _type = _child.type;
                    
                    if (_type != "Chest")
                    {
                    }
                    else
                    {
                        var _data = _child.data;
                        
                        if (is_numeric(_data) && _data >= 0)
                        {
                            _material = ds_map_find_value(_data, "Material");
                            break;
                        }
                    }
                }
            }
            
            if (_material == undefined)
                _material = choose("leather", "metal", "cloth");
            
            repeat (irandom_range(3, 4))
            {
                var _item = 4871;
                
                switch (_material)
                {
                    case "cloth":
                        _item = choose(4871, 4871, 1437, 1437, 3861, 5838);
                        break;
                    
                    case "metal":
                        _item = choose(1887, 1887, 4657, 4657, 2561, 2604);
                        break;
                    
                    case "leather":
                        _item = choose(5717, 5717, 1110, 1110, 6334, 53);
                        break;
                    
                    default:
                        _item = choose(4871, 4871, 1437, 1437, 3861, 5838, 1887, 1887, 4657, 4657, 2561, 2604, 5717, 5717, 1110, 1110, 6334, 53);
                        break;
                }
                
                scr_inventory_add_item(_item);
            }
        }
        
        randomize();
    }
}

function scr_caravanEventFollowerEventGiftFodder()
{
    with (o_npc_darrel_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            with (scr_inventory_add_item(6445))
                stack = irandom_range(50, 75);
        }
        
        randomize();
    }
}

function scr_caravanEventFollowerEventGiftMaterials()
{
    with (o_npc_darrel_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            repeat (irandom_range(4, 6))
            {
                var _item = choose(5084, 5269, 5268, 5230, 5083, 5251, 5183, 5218, 1917, 1887);
                scr_inventory_add_item(_item);
            }
        }
        
        randomize();
    }
}
