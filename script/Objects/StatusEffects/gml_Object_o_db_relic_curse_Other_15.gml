event_inherited();

if (stage > 0)
    stage = 0;

__dsDebuggerMapClear(data);
var _value = max(-3 + stage, -13);
ds_map_add(data, "Health_Restoration", _value);
ds_map_add(data, "MP_Restoration", _value);
ds_map_add(data, "Unholy_Resistance", _value);
ds_map_add(data, "max_hp", _value);
