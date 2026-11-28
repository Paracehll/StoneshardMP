event_inherited();
var _hours = scr_timeGetPassed(save_counter, 2);
var _value = min(_hours * 0.25, 25);
ds_map_set(data, "Received_XP", -20);
ds_map_set(data, "ReputationGainGlobal", -_value);
ds_map_set(data, "Trade_Favorability", -_value / 100);
