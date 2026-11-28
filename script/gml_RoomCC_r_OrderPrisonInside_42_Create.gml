target_array = [214114, 214114, 214114, 214114];
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
myfloor = "S1";
myfloor_counter = "S1";
idle_state = false;
havePenaltyAttack = false;

if (scr_globaltile_get("orderPrisonTime") == -4)
{
    var _timestamp = scr_timeGetTimestamp();
    scr_globaltile_set("orderPrisonTime", _timestamp);
}

combat_array = [];
can_trade_array = [0, 0, 0, 0];
scr_temp_incr_atr("CTA", -100, -4, id, id);
scr_temp_incr_atr("Health_Restoration", -100, -4, id, id);
