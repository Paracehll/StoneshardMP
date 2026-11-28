event_inherited();
var _data = data;
var _effect = scr_states_calc_psy_effect_multiplier(id);

with (o_player)
{
    var _morale = scr_atr("Morale");
    __dsDebuggerMapClear(_data);
    ds_map_add(_data, "Received_XP", 10 * _effect);
    ds_map_add(_data, "Fortitude", max(0, math_round(_morale / 5) * _effect));
    ds_map_add(_data, "Morale_Change", 0.01 * _effect);
    ds_map_add(_data, "Pain_Change", -0.01 * _effect);
    ds_map_add(_data, "Fatigue_Gain", 10 * _effect);
}
