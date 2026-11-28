function scr_move_to_settlement(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_move_to_settlement"))
    {
        if (global.__smh_scr_move_to_settlement)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_move_to_settlement", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = 0;
    
    scr_globaltile_set("VerrenCart", false, global.playerGridX, global.playerGridY);
    var _target = scr_glmap_getLocation(arg0);
    var _distance = scr_tile_distance_xy(global.playerGridX, global.playerGridY, _target.x, _target.y, true);
    global.skipTimeHours = ceil(_distance * 0.5);
    global.playerGridX = _target.x;
    global.playerGridY = _target.y;
    
    if (arg1 != 0)
    {
        arg1 = math_round(_distance * scr_move_to_settlement_price());
        scr_gold_write_off(arg1, -4, false);
        scr_characterGoldSpend("spentCabs", arg1);
    }
    
    scr_globaltile_set("VerrenCart", true, global.playerGridX, global.playerGridY);
    global.position_tag = "fasttravel";
    audio_play_sound(snd_move_horse_cart, 2, 0);
    
    if (scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Travel") == 0)
    {
        scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_FindKnud", 0);
        scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Travel", 1);
    }
    else if (scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Brynn") == 0 && arg0 == "BrynnSuburbs")
    {
        scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Brynn", 1);
        scr_quest_set_complete("GatheringCaravan");
    }
    
    scr_smoothFastTravel(scr_globaltile_get_room(), ceil(_distance * 0.5));
}

function scr_move_to_settlement_price(arg0 = -4)
{
    var _tile_cost = 4;
    
    if (arg0 != -4)
    {
        var _target = scr_glmap_getLocation(arg0);
        var _distance = scr_tile_distance_xy(global.playerGridX, global.playerGridY, _target.x, _target.y, true);
        return math_round(_distance * _tile_cost);
    }
    else
    {
        return _tile_cost;
    }
}
