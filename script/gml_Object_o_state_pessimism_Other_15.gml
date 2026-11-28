event_inherited();
var _data = data;

with (o_player)
{
    __dsDebuggerMapClear(_data);
    ds_map_add(_data, "Received_XP", -10);
    ds_map_add(_data, "Morale_Change", -0.01);
    var _morale = scr_atr("Morale");
    var _temp = math_round((100 - _morale) / 5);
    ds_map_add(_data, "Fortitude", -_temp);
    ds_map_add(_data, "Healing_Received", -_temp);
    ds_map_add(_data, "Fatigue_Gain", -_temp);
}
