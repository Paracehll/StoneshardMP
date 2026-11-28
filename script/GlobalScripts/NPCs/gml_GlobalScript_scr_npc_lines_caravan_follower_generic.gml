function scr_npc_lines_caravan_count_follower_npcs()
{
    var _count = 0;
    
    with (o_NPC)
    {
        if (scr_caravanFollowerExists(object_get_name(object_index)) && !scr_npc_get_global_info("is_quest"))
            _count++;
    }
    
    return _count;
}

function scr_npc_lines_caravan_check_if_sole_follower()
{
    if (scr_npc_lines_caravan_count_follower_npcs() == 1)
        return true;
    
    return false;
}

function scr_npc_lines_caravan_check_location_nearby(arg0)
{
    if (argument_count > 1)
    {
        for (var i = 0; i < argument_count; i++)
        {
            if (scr_npc_lines_caravan_check_location_nearby(argument[i]))
                return true;
        }
        
        return false;
    }
    
    var _area_size = 2;
    var xx = -_area_size;
    
    while (xx <= _area_size)
    {
        var _px = global.playerGridX + xx;
        var yy = -_area_size;
        
        while (yy <= _area_size)
        {
            if (xx == 0 && yy == 0)
            {
            }
            else
            {
                var _py = global.playerGridY + yy;
                
                if (scr_globaltile_get("Location", _px, _py) == arg0)
                    return true;
            }
            
            yy++;
        }
        
        xx++;
    }
    
    return false;
}

function scr_npc_lines_caravan_verrenComm_start(arg0)
{
    if (live_call(arg0))
        return global.live_result;
    
    with (o_dialogue)
    {
        scr_dialogue_take_money(arg0);
        var _type = scr_dialogue_variable_get("CommAType");
        var _suffix = "A";
        
        if (!is_string(_type))
        {
            _type = scr_dialogue_variable_get("CommBType");
            _suffix = "B";
            
            if (!is_string(_type))
                exit;
        }
        
        var _timestamp_key = "verrenCaravanComm" + string_upper(_suffix) + string_upper(_type) + "_timestamp";
        
        with (owner)
        {
            var _timestamp = scr_timeGetTimestamp();
            scr_npc_set_global_info(_timestamp_key, _timestamp);
            var _timestamp_count = scr_npc_get_global_info("activeCommTimestampsCount");
            scr_npc_set_global_info("activeCommTimestampsCount", _timestamp_count + 1);
            print("timestamp", _timestamp_key, "set:", _timestamp, "\nCurrently active timestamps:", _timestamp_count);
            scr_dialogue_complete(_timestamp_key, true);
        }
    }
}

function scr_npc_lines_caravan_verrenComm_check_timestamp(arg0)
{
    if (live_call(arg0))
        return global.live_result;
    
    var _suffix = string_char_at(arg0, 1);
    var _type = string_lower(string_char_at(arg0, 2));
    var _letter_index = (ord(_suffix) - 65) + 1;
    var _timestamp_key = "verrenCaravanComm" + arg0 + "_timestamp";
    
    if (scr_dialogue_complete(_timestamp_key))
    {
        var _dialog_id = "verren_comm" + string(_letter_index) + _type + "_final";
        var _timestamp = scr_npc_get_global_info(_timestamp_key);
        
        if (!scr_dialogue_complete(_dialog_id) && scr_timeGetPassed(_timestamp) >= 1440)
            return true;
    }
    
    return false;
}

function scr_npc_lines_caravan_verrenComm_check_prepare_rewards()
{
    if (live_call())
        return global.live_result;
    
    if (!(scr_dialogue_complete("verrenCommB00") || scr_dialogue_complete("verrenCommA00")))
        return false;
    
    with (o_verren_brynn)
    {
        caravan_comm_dialog_rewards = [];
        caravan_comm_dialog_id = undefined;
        
        if (scr_npc_get_global_info("activeCommTimestampsCount") <= 0)
            return false;
        
        var _rewards = 
        {
            AA: 7884,
            BA: 3041,
            BB: 6079,
            BC: 4067
        };
        var _pairs = variable_struct_get_names(_rewards);
        var _pair_count = array_length(_pairs);
        var i = _pair_count - 1;
        
        while (i >= 0)
        {
            var _pair = _pairs[i];
            
            if (scr_npc_lines_caravan_verrenComm_check_timestamp(_pair))
            {
                var _item = variable_struct_get(_rewards, _pair);
                var _item_name = object_get_name(_item);
                
                if (!scr_dialogue_complete("verrenCaravanCommRewardGiven" + _item_name))
                {
                    if (_pair == "AA")
                        caravan_comm_dialog_id = "verren_comm1_final";
                    else
                        caravan_comm_dialog_id = "verren_comm2_final";
                    
                    array_push(caravan_comm_dialog_rewards, _item);
                }
            }
            
            i--;
        }
        
        print("Verren comm rewards:", caravan_comm_dialog_rewards);
        
        if (array_length(caravan_comm_dialog_rewards) > 0)
            return true;
    }
    
    return false;
}

function scr_npc_lines_caravan_verrenComm_give_rewards()
{
    if (live_call())
        return global.live_result;
    
    var _container = -4;
    
    with (o_verren_brynn)
    {
        var _item_list = caravan_comm_dialog_rewards;
        
        if (is_array(_item_list))
        {
            var _count = array_length(_item_list);
            
            if (_count > 0)
            {
                with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
                {
                    for (var i = 0; i < _count; i++)
                    {
                        var _item = _item_list[i];
                        var _item_name = object_get_name(_item);
                        scr_dialogue_complete("verrenCaravanCommRewardGiven" + _item_name, true);
                        scr_inventory_add_item(_item, id);
                    }
                    
                    _container = id;
                }
                
                var _timestamp_count = scr_npc_get_global_info("activeCommTimestampsCount");
                scr_npc_set_global_info("activeCommTimestampsCount", _timestamp_count - _count);
                print("Given", _count, "rewards. Current active timestamps:", scr_npc_get_global_info("activeCommTimestampsCount"));
            }
            
            caravan_comm_dialog_id = undefined;
            caravan_comm_dialog_rewards = undefined;
        }
    }
    
    return _container;
}

function scr_npc_lines_caravan_verrenComm_has_rewards()
{
    with (o_verren_brynn)
    {
        if (is_array(caravan_comm_dialog_rewards) && array_length(caravan_comm_dialog_rewards) > 0)
            return true;
    }
    
    return false;
}

function scr_npc_lines_caravan_verrenComm_check_trigger()
{
    with (o_verren_brynn)
    {
        scr_npc_lines_caravan_verrenComm_check_prepare_rewards();
        scr_dialogue_proximity_activation_check_turn();
        
        if (scr_npc_lines_caravan_verrenComm_has_rewards())
            scr_caravanEventDelete(true);
    }
}

function scr_caravanFollowerEventSeedGetCurrent()
{
    assert(instance_is(self, 831));
    var _seed = scr_npc_get_global_info("follower_event_seed");
    
    if (!is_numeric(_seed) || _seed <= 0)
    {
        _seed = global.seed + scr_timeGetTimestamp();
        _seed = (_seed * 48271) % 2147483647;
        scr_npc_set_global_info("follower_event_seed", _seed);
    }
    
    return _seed;
}

function scrCaravanFollowerEventSeedSetNext()
{
    assert(instance_is(self, 831));
    var _seed = scr_caravanFollowerEventSeedGetCurrent();
    random_set_seed(_seed);
    _seed = (_seed * 48271) % 2147483647;
    scr_npc_set_global_info("follower_event_seed", _seed);
}
