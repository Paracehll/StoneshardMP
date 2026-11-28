scr_globaltile_set("has_crime", true, gridX, gridY);
scr_globaltile_set("NPCPanicState", "cheel", gridX, gridY);
scr_globaltile_set("reputation", math_round(2499.5), gridX, gridY);
scr_globaltile_set("rentRoomDays", 0, gridX, gridY);
scr_globaltile_set("rentRoomTimestamp", 0, gridX, gridY);
var _npc_data = __dsDebuggerMapCreate();
scr_globaltile_set_map("npc_data", _npc_data, gridX, gridY);
var linked_dungeons = __dsDebuggerListCreate();
scr_globaltile_set_list("linked_dungeons", linked_dungeons, gridX, gridY);

if (object_index != o_globalmap_brewery)
{
    var _economic_data = __dsDebuggerMapCreate();
    var _timestamp = scr_timeGetTimestamp();
    
    if (object_index == o_globalmap_brynn || object_index == o_globalmap_osbrook)
    {
        ds_map_add(_economic_data, "BP_Fluctuation", 0);
        ds_map_add(_economic_data, "SP_Fluctuation", 0);
    }
    else
    {
        ds_map_add(_economic_data, "BP_Fluctuation", random_range(-0.1, 0.1));
        ds_map_add(_economic_data, "SP_Fluctuation", random_range(-0.1, 0.1));
    }
    
    ds_map_add(_economic_data, "Settlement_Restock_Timestamp", _timestamp);
    ds_map_add_map(_economic_data, "supply_demand_data_price", __dsDebuggerMapCreate());
    ds_map_add_map(_economic_data, "supply_demand_data", __dsDebuggerMapCreate());
    scr_globaltile_set_map("economic_data", _economic_data, gridX, gridY);
}

event_inherited();
