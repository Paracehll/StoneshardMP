function scr_npc_lines_caravan_follower_alda_loyalty2_reward()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(599);
}

function scr_caravanFollowerEventAldaHuntStart(arg0)
{
    if (!instance_exists(o_npc_alda_caravan))
    {
        print_w("No instance of `o_npc_alda_caravan` found");
        exit;
    }
    
    var _hunt_duration = 1440;
    
    with (o_npc_alda_caravan)
    {
        var _timestamp = scr_timeGetTimestamp();
        var _crit_probability = 0.3;
        var _bonus_probability = 0.15;
        
        if (arg0 >= 500)
        {
            _crit_probability = 1;
            _bonus_probability = 0.6;
        }
        else if (arg0 >= 250)
        {
            _crit_probability = 0.5;
            _bonus_probability = 0.3;
        }
        
        scr_npc_set_global_info("eventHuntActive", true);
        scr_npc_set_global_info("eventHuntTimestamp", _timestamp + _hunt_duration);
        scr_npc_set_global_info("eventHuntCritProbability", _crit_probability);
        scr_npc_set_global_info("eventHuntBonusProbability", _bonus_probability);
    }
    
    scr_dialogue_take_money(arg0);
}

function scr_caravanFollowerEventAldaHuntRollCritChance()
{
    if (!instance_exists(o_npc_alda_caravan))
    {
        print_w("No instance of `o_npc_alda_caravan` found");
        exit;
    }
    
    var _result = false;
    
    with (o_npc_alda_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        var _chance = scr_npc_get_global_info("eventHuntCritProbability");
        
        if (random(1) <= _chance)
            _result = true;
        
        randomize();
    }
    
    return _result;
}

function scr_caravanFollowerEventAldaHuntRollBonusChance()
{
    if (!instance_exists(o_npc_alda_caravan))
    {
        print_w("No instance of `o_npc_alda_caravan` found");
        exit;
    }
    
    var _result = false;
    
    with (o_npc_alda_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        var _chance = scr_npc_get_global_info("eventHuntBonusProbability");
        
        if (random(1) <= _chance)
            _result = true;
        
        randomize();
    }
    
    return _result;
}

function scr_caravanFollowerEventAldaHuntReward(arg0)
{
    with (o_npc_alda_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            if (arg0)
            {
                repeat (1)
                    scr_inventory_add_item(choose(5110, 5111, 5102, 5104, 5105, 7143, 3445));
                
                repeat (irandom_range(1, 2))
                    scr_inventory_add_item(choose(5087, 5085, 1620, 3066, 2069, 862, 839, 5094));
                
                repeat (irandom_range(2, 4))
                    scr_inventory_add_item(choose(4915, 4906, 4920, 4928));
            }
            else
            {
                repeat (1)
                    scr_inventory_add_item(choose(5110, 5080, 5091, 1773, 1936, 5111, 5101, 5107, 5099, 4159, 2874));
                
                repeat (irandom_range(1, 3))
                    scr_inventory_add_item(choose(4915, 4906, 4920, 4928));
            }
        }
        
        randomize();
    }
}

function scr_caravanFollowerEventAldaHuntBonusReward(arg0)
{
    var __decide_consum_by_location_tier = function(arg0, arg1)
    {
        var _key = scr_weapon_array_get_consum(arg1, "", true, [0, arg0]);
        
        if (is_string(_key))
        {
            var _object = __asset_get_index("o_inv_" + _key);
            
            if (!object_exists(_object))
            {
                print_e("couldn't find the object of o_inv_" + _key);
                return undefined;
            }
            
            return _object;
        }
        
        return undefined;
    };
    
    var _location_tier = max(1, scr_globaltile_generation_get("spawnTier", global.playerGridX, global.playerGridY, 1));
    
    with (o_npc_alda_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            switch (arg0)
            {
                case 0:
                    scr_inventory_add_item(choose(1403, 5232, 5226, 5234, 5213, 5214, 5231, 5197, 5217, 5200, 5199, 5203));
                    
                    repeat (irandom_range(1, 3))
                    {
                        var _item = __decide_consum_by_location_tier(_location_tier, choose("medicine", "valuable"));
                        
                        if (is_numeric(_item) && object_exists(_item))
                            scr_inventory_add_item(_item);
                    }
                    
                    break;
                
                case 1:
                    repeat (1)
                    {
                        var _item = choose(5082, 5058, 5083, 5213, 5214, 5084);
                        
                        repeat (irandom_range(3, 6))
                            scr_inventory_add_item(_item);
                    }
                    
                    break;
                
                case 2:
                    var _item = __decide_consum_by_location_tier(_location_tier, "valuable");
                    
                    if (is_numeric(_item) && object_exists(_item))
                        scr_inventory_add_item(_item);
                    
                    var _lvl = scr_atr("LVL");
                    var _min = _lvl * 4;
                    var _max = _lvl * 10;
                    var _amount = irandom_range(_min, _max);
                    
                    while (_amount > 0)
                    {
                        scr_inventory_add_item(4776, id, min(_amount, 100));
                        _amount -= 100;
                    }
                    
                    break;
            }
        }
        
        randomize();
    }
}

function scr_caravanFollowerEventAldaHuntCheckActive()
{
    with (o_npc_alda_caravan)
        return scr_npc_get_global_info("eventHuntActive");
    
    return false;
}

function scr_caravanFollowerEventAldaHuntCheckComplete()
{
    with (o_npc_alda_caravan)
    {
        if (!scr_npc_get_global_info("eventHuntActive"))
            return false;
        
        var _hunt_timestamp = scr_npc_get_global_info("eventHuntTimestamp");
        
        if (_hunt_timestamp <= scr_timeGetTimestamp())
            return true;
    }
    
    return false;
}

function scr_caravanFollowerEventAldaHuntDisable()
{
    if (!instance_exists(o_npc_alda_caravan))
    {
        print_w("No instance of `o_npc_alda_caravan` found");
        exit;
    }
    
    with (o_npc_alda_caravan)
    {
        scr_npc_set_global_info("eventHuntActive", false);
        scr_npc_set_global_info("eventHuntTimestamp", -4);
    }
}

function scr_caravanFollowerEventAldaGiftFood()
{
    with (o_npc_alda_caravan)
    {
        var _price_low = 20;
        var _price_high = 81;
        scrCaravanFollowerEventSeedSetNext();
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            for (var _iteration = 0; _iteration < 1000; _iteration++)
            {
                var _key = scr_weapon_array_get_consum("dish", "");
                var _data = ds_map_find_value(global.consum_stat_data, _key);
                
                if (__is_undefined(_data))
                    continue;
                
                var _price = ds_map_find_value(_data, "Price") ?? 1;
                
                if (number_in_range(_price, _price_low, _price_high))
                {
                    var _object = __asset_get_index("o_inv_" + string(_key));
                    
                    if (!object_exists(_object))
                    {
                        print_e("couldn't find the object of o_inv_" + string(_key));
                    }
                    else
                    {
                        scr_inventory_add_item(_object);
                        break;
                    }
                }
            }
        }
        
        randomize();
    }
}

function scr_caravanFollowerEventAldaGiftIngredients()
{
    with (o_npc_alda_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            repeat (irandom_range(2, 3))
                scr_inventory_add_item(choose(4993, 8026, 2015, 5219, 1667, 4995, 4997));
            
            repeat (irandom_range(4, 6))
                scr_inventory_add_consum_category(choose("fruit", "vegetable"), "");
        }
        
        with (o_npc_alda_caravan)
        {
            if (sprite_index == s_npc_Alda_caravan_trade_loop)
                tradeLoopToEndAnimation = true;
        }
        
        randomize();
    }
}

function scr_caravanFollowerEventAldaGiftTrophy()
{
    with (o_npc_alda_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            var _item = choose(5080, 5085, 5094, 862, 2069, 2874, 3066, 1620, 1472, 839);
            
            repeat (irandom_range(1, 2))
                scr_inventory_add_item(_item);
        }
        
        randomize();
    }
}
