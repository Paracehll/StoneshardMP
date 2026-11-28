event_inherited();
var _data = data;

with (o_player)
{
    __dsDebuggerMapClear(_data);
    ds_map_add(_data, "Healing_Received", -50);
    ds_map_add(_data, "MP_Restoration", -50);
    ds_map_add(_data, "Damage_Received", 10);
    var _pain = scr_atr("Pain");
    var _temp = (_pain + 100) - ((100 * HP) / max_hp);
    _temp = math_round(_temp);
    ds_map_add(_data, "Lifesteal", _temp);
    ds_map_add(_data, "Manasteal", _temp);
    ds_map_add(_data, "Bonus_Range", -1);
}
