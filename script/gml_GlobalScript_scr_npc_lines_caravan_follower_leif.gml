function scr_npc_lines_caravan_follower_leif_quarrel_cutscene_1()
{
    var _target_x = 0;
    var _target_y = 0;
    
    if (!(instance_exists(o_npc_leif) && instance_exists(o_npc_leif_merc01)))
        exit;
    
    scr_cutscene_start();
    _target_x = (o_npc_leif.x + o_npc_leif_merc01.x) / 2;
    _target_y = ((o_npc_leif.y + o_npc_leif_merc01.y) / 2) + 26;
    
    with (o_player)
        scr_dialogue_cutscene_seq_start_walk(id, _target_x, _target_y);
}

function scr_npc_lines_caravan_follower_leif_event_siegecamp_check()
{
    var _location = scr_glmap_getLocation("OldSiegeCamp");
    
    if (_location)
    {
        if (scr_globaltile_get("isOpen", _location.x, _location.y))
            return true;
    }
    
    return false;
}

function scr_caravanFollowerEventLeifGambleStart(arg0)
{
    if (!instance_exists(o_npc_leif_caravan))
    {
        print_w("No instance of `o_npc_leif_caravan` found");
        exit;
    }
    
    var _event_duration = 1440;
    
    with (o_npc_leif_caravan)
    {
        var _timestamp = scr_timeGetTimestamp();
        scr_npc_set_global_info("eventGambleActive", true);
        scr_npc_set_global_info("eventGambleTimestamp", _timestamp + _event_duration);
        scr_npc_set_global_info("eventGambleBetAmount", arg0);
    }
    
    scr_dialogue_take_money(arg0);
}

function scr_caravanFollowerEventLeifGambleCheckActive()
{
    with (o_npc_leif_caravan)
        return scr_npc_get_global_info("eventGambleActive");
}

function scr_caravanFollowerEventLeifGambleCheckComplete()
{
    with (o_npc_leif_caravan)
    {
        if (!scr_npc_get_global_info("eventGambleActive"))
            return false;
        
        var _event_timestamp = scr_npc_get_global_info("eventGambleTimestamp");
        
        if (_event_timestamp <= scr_timeGetTimestamp())
            return true;
    }
    
    return false;
}

function scr_caravanFollowerEventLeifGambleRollSuccess(arg0)
{
    var _result = false;
    
    with (o_npc_leif_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        if (scr_npc_get_global_info("eventGambleActive"))
        {
            if (random(1) <= arg0)
                _result = true;
        }
        
        randomize();
    }
    
    return _result;
}

function scr_caravanFollowerEventLeifGambleRollBonus(arg0)
{
    var _result = false;
    
    with (o_npc_leif_caravan)
    {
        scrCaravanFollowerEventSeedSetNext();
        
        if (scr_npc_get_global_info("eventGambleActive"))
        {
            if (random(1) <= arg0)
                _result = true;
        }
        
        randomize();
    }
    
    return _result;
}

function scr_caravanFollowerEventLeifGambleReward(arg0 = 2)
{
    with (o_npc_leif_caravan)
    {
        if (!scr_npc_get_global_info("eventGambleActive"))
            exit;
        
        var _amount = scr_npc_get_global_info("eventGambleBetAmount");
        
        if (_amount > 0)
            scr_reward_ext(_amount * arg0, true);
    }
}

function scr_caravanFollowerEventLeifGambleRewardBonus()
{
    with (o_npc_leif_caravan)
    {
        if (!scr_npc_get_global_info("eventGambleActive"))
            exit;
        
        scrCaravanFollowerEventSeedSetNext();
        var _tier_min = 2;
        var _tier_max = 3;
        var _slot = choose("Head", "Arms", "Legs", "Waist", "Ring", "Amulet");
        var _durability_mult = random_range(0.51, 0.85);
        var _tags = "aldor common";
        var _item = scr_find_weapon_params(_tier_min, _tier_max, _slot, "all", _tags);
        
        if (is_string(_item) && string_length(_item))
        {
            with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
            {
                with (scr_inventory_add_weapon(_item))
                    scr_inv_atr_set("Duration", 100 * _durability_mult);
            }
        }
        else
        {
            print_e(string("Invalid item: {0} ({1} {2})", _item, _tags, _slot));
        }
        
        randomize();
    }
}

function scr_caravanFollowerEventLeifGambleDisable()
{
    with (o_npc_leif_caravan)
    {
        scr_npc_set_global_info("eventGambleActive", false);
        scr_npc_set_global_info("eventGambleTimestamp", -4);
        scr_npc_set_global_info("eventGambleBetAmount", -4);
    }
}

function scr_caravanFollowerEventLeifGiftXP(arg0)
{
    arg0 = scr_get_XP(arg0);
    scr_actionsLogXP("giftXPLeif", [scr_actionsLogGetName(5376)], arg0);
}

function scr_caravanFollowerEventLeifGiftTrade()
{
    var _event_duration = 2880;
    
    with (o_npc_leif_caravan)
    {
        var _timestamp = scr_timeGetTimestamp();
        scr_npc_set_global_info("eventGiftTradeActiveUntil", _timestamp + _event_duration);
        scr_npc_restock(true);
        scr_caravanFollowerEventLeifGiftTradeCheck(false, true);
    }
}

function scr_caravanFollowerEventLeifGiftTradeCheck(arg0, arg1)
{
    with (o_npc_leif_caravan)
    {
        var _event_timestamp = scr_npc_get_global_info("eventGiftTradeActiveUntil");
        
        if (_event_timestamp >= scr_timeGetTimestamp())
        {
            if (arg0)
                scr_npc_stock_size_init(++Stock_Size);
            
            if (arg1)
                Selling_Prices -= 0.3;
        }
    }
}

function scr_caravanFollowerEventLeifGiftTraining()
{
    with (o_npc_leif_caravan)
    {
        scr_caravanFollowerPerksSetValue("Personal_Training", "perk_kd", 0);
        scr_npc_set_global_info("eventGiftTrainingBoost", true);
    }
}

function scr_caravanFollowerEventLeifGiftTrainingIsActive()
{
    with (o_npc_leif_caravan)
    {
        if (scr_npc_get_global_info("eventGiftTrainingBoost"))
            return true;
    }
    
    return false;
}

function scr_caravanFollowerEventLeifGiftTrainingDisable()
{
    with (o_npc_leif_caravan)
    {
        if (scr_npc_get_global_info("eventGiftTrainingBoost"))
            scr_npc_set_global_info("eventGiftTrainingBoost", false);
    }
}
