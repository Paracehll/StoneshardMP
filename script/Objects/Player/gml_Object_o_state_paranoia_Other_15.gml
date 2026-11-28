event_inherited();
var _data = data;
__dsDebuggerMapClear(_data);

with (target)
{
    var _fatigue = scr_atr("Fatigue");
    ds_map_add(_data, "Fatigue_Change", 0.02);
    ds_map_add(_data, "Abilities_Energy_Cost", _fatigue);
    ds_map_add(_data, "Damage_Received", _fatigue * 0.5);
    ds_map_add(_data, "FMB", _fatigue * 0.5);
    ds_map_add(_data, "Miscast_Chance", _fatigue * 0.5);
}
