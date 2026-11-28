function scr_npc_lines_fence_check_seed_update()
{
    with (o_npc_fence_brynn)
    {
        var _last_reseed = scr_npc_get_global_info("last_rumor_reseed_timestamp");
        
        if (_last_reseed <= 0 || scr_timeGetPassed(_last_reseed, 2) >= 24)
        {
            var _t = (ds_map_find_value(global.timeDataMap, "months") * 30) + ds_map_find_value(global.timeDataMap, "days");
            rumorGenSeed = (global.seed + (_t * 48271)) % 2147483647;
            scr_npc_set_global_info("last_rumor_reseed_timestamp", scr_timeGetTimestamp());
            scr_npc_set_global_info("rumor_gen_seed", rumorGenSeed);
        }
        else
        {
            rumorGenSeed = scr_npc_get_global_info("rumor_gen_seed");
        }
        
        if (!rumorGenSeed)
            rumorGenSeed = global.seed;
    }
}

function scr_npc_lines_fence_rumor_set_seed()
{
    scr_npc_lines_fence_check_seed_update();
    
    with (o_npc_fence_brynn)
        random_set_seed(rumorGenSeed);
}

function scr_npc_lines_fence_rumor_dungeon()
{
    with (o_npc_fence_brynn)
    {
        var _can_generate = true;
        var _timestamp = scr_npc_get_global_info("dungeonCD");
        
        if (_timestamp != -4)
        {
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed >= 0)
            {
                if ((rumorDungeonCD - _hoursPassed) > 0)
                    _can_generate = false;
            }
        }
        
        if (_can_generate)
        {
            var _list = __dsDebuggerListCreate();
            scr_npc_lines_fence_rumor_set_seed();
            scr_rumors_find(_list, "Bastion", 50);
            scr_rumors_find(_list, "Catacombs", 50);
            scr_rumors_find(_list, "Crypt", 50);
            randomize();
            var _count = ds_list_size(_list);
            
            if (_count > 0)
            {
                var _px = global.playerGridX;
                var _py = global.playerGridY;
                var _distance_max = infinity;
                var _location = undefined;
                
                for (var _index = 0; _index < _count; _index++)
                {
                    var _random_location = ds_list_find_value(_list, _index);
                    
                    if (__is_undefined(_random_location))
                        continue;
                    
                    var _x = _random_location.x;
                    var _y = _random_location.y;
                    var _distance = scr_tile_distance_xy(_x, _y, _px, _py);
                    
                    if (_distance < _distance_max)
                    {
                        _location = _random_location;
                        _distance_max = _distance;
                    }
                }
                
                if (is_struct(_location))
                {
                    var _rumor_info = ds_map_find_value(global.rumors_map, _location.name);
                    
                    if (__is_undefined(_rumor_info))
                        _rumor_info = ds_map_find_value(global.rumors_map, _location.class);
                    
                    if (__is_undefined(_rumor_info))
                        _rumor_info = ds_map_find_value(global.rumors_map, _location.subtype);
                    
                    var _line_info = scr_rumor_get_dialogue_line(id, _rumor_info);
                    rumor_id = _line_info[0];
                    rumor_variant = _line_info[2];
                    rumor_line = undefined;
                    rumor_x = _location.x;
                    rumor_y = _location.y;
                    rumorPrice = 400;
                    
                    if (scr_dialogue_complete("ringVerrenFence02"))
                        rumorPrice = 350;
                    
                    rumorTypeCD = "dungeonCD";
                }
            }
            
            _list = __dsDebuggerListDestroy(_list);
        }
    }
}

function scr_npc_lines_fence_rumor_camp()
{
    with (o_npc_fence_brynn)
    {
        var _can_generate = true;
        var _timestamp = scr_npc_get_global_info("rumorCampCD");
        
        if (_timestamp != -4)
        {
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed >= 0)
            {
                if ((rumorCampCD - _hoursPassed) > 0)
                    _can_generate = false;
            }
        }
        
        if (_can_generate)
        {
            scr_npc_lines_fence_rumor_set_seed();
            
            repeat (3)
            {
                var _type = choose("Camp", "CrawlerBanditcamp", "HiveBanditcamp");
                rumor_id = scr_rumors_choose(_type, 50, true);
                
                if (!__is_undefined(rumor_id))
                    break;
            }
            
            randomize();
            
            if (!is_string(rumor_id))
                break;
            
            rumorPrice = 150;
            
            if (scr_dialogue_complete("ringVerrenFence02"))
                rumorPrice = 150;
            
            rumorTypeCD = "rumorCampCD";
        }
    }
}

function scr_npc_lines_fence_rumor_hunt()
{
    with (o_npc_fence_brynn)
    {
        var _can_generate = true;
        var _timestamp = scr_npc_get_global_info("rumorHuntCD");
        
        if (_timestamp != -4)
        {
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed >= 0)
            {
                if ((rumorHuntCD - _hoursPassed) > 0)
                    _can_generate = false;
            }
        }
        
        if (_can_generate)
        {
            scr_npc_lines_fence_rumor_set_seed();
            rumor_id = scr_rumors_choose("Monster", 50, true);
            randomize();
            
            if (!is_string(rumor_id))
                break;
            
            rumorPrice = 200;
            
            if (scr_dialogue_complete("ringVerrenFence02"))
                rumorPrice = 200;
            
            rumorTypeCD = "rumorHuntCD";
        }
    }
}

function scr_npc_lines_fence_rumor_cave()
{
    with (o_npc_fence_brynn)
    {
        var _can_generate = true;
        var _timestamp = scr_npc_get_global_info("rumorHuntCD");
        
        if (_timestamp != -4)
        {
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed >= 0)
            {
                if ((rumorHuntCD - _hoursPassed) > 0)
                    _can_generate = false;
            }
        }
        
        if (_can_generate)
        {
            scr_npc_lines_fence_rumor_set_seed();
            rumor_id = scr_rumors_choose("Cave", 50, true);
            randomize();
            
            if (!is_string(rumor_id))
                break;
            
            rumorPrice = 300;
            
            if (scr_dialogue_complete("ringVerrenFence02"))
                rumorPrice = 200;
            
            rumorTypeCD = "rumorHuntCD";
        }
    }
}

function scr_npc_lines_fence_rumor_poi()
{
    with (o_npc_fence_brynn)
    {
        var _can_generate = true;
        var _timestamp = scr_npc_get_global_info("rumorPoiCD");
        
        if (_timestamp != -4)
        {
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed >= 0)
            {
                if ((rumorPoiCD - _hoursPassed) > 0)
                    _can_generate = false;
            }
        }
        
        if (_can_generate)
        {
            scr_npc_lines_fence_rumor_set_seed();
            rumor_id = scr_rumors_choose("PointOfInterest", 50, true);
            randomize();
            
            if (!is_string(rumor_id))
                break;
            
            rumorPrice = 500;
            
            if (scr_dialogue_complete("ringVerrenFence02"))
                rumorPrice = 350;
            
            rumorTypeCD = "rumorPoiCD";
        }
    }
}

function scr_npc_lines_fence_rumors_open()
{
    with (o_npc_fence_brynn)
    {
        if (!is_string(rumor_id))
            break;
        
        scr_rumors_open(id, true);
        scr_gold_write_off(rumorPrice);
        scr_characterGoldSpend("spentDialogues", rumorPrice);
        var _timestamp = scr_timeGetTimestamp();
        scr_npc_set_global_info(rumorTypeCD, _timestamp);
    }
}

function scr_npc_lines_fence_rumors_exist()
{
    with (o_npc_fence_brynn)
        return !__is_undefined(rumor_id);
}

function scr_npc_lines_fence_rumors_cancel()
{
    with (o_npc_fence_brynn)
        rumor_id = undefined;
}

function scr_npc_lines_fence_rumors_rumorsFenceNoMoney()
{
    with (o_npc_fence_brynn)
    {
        if (__is_undefined(rumor_id))
            return false;
        
        if (o_player.gold >= rumorPrice)
            return false;
    }
    
    return true;
}

function scr_npc_lines_bandit_fence()
{
    scr_dialogue_complete("banditFenceHideout00", 1);
    scr_close_dialog();
}

function scr_npc_lines_fence_ring()
{
    scr_dialogue_complete("ringVerrenFence02", 1);
    
    with (o_npc_fence_brynn)
    {
        scr_npc_set_global_info("bonus_buying_price", 5);
        scr_npc_set_global_info("bonus_selling_price", -15);
    }
}
