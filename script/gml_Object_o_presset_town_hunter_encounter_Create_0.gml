event_inherited();

spawn = function()
{
    var _timestamp = scr_globaltile_get("hunterNPCTimestamp");
    
    if (_timestamp == -4 || scr_timeGetPassed(_timestamp, 3) >= choose(1, 2))
    {
        var _bool = choose(true, false);
        scr_globaltile_set("isHunterLocated", _bool);
        scr_globaltile_set("isHunterLocated", !_bool, other_town_x, other_town_y);
        scr_globaltile_set("hunterNPCTimestamp", scr_timeGetTimestamp());
        scr_globaltile_set("hunterNPCTimestamp", scr_timeGetTimestamp(), other_town_x, other_town_y);
    }
    
    if (scr_globaltile_get("isHunterLocated") && !scr_dialogue_complete("bran_is_dead"))
    {
        if (ds_list_empty(instanceList))
        {
            room_pack_store_instances(instanceList);
            scr_preset_create(x, y, choose("r_prce_Trapper_A", "r_prce_Trapper_B"), global.presets_map_encounter);
        }
    }
    else
    {
        despawn();
    }
};
