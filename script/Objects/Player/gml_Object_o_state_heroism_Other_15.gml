event_inherited();
var _data = data;
var _stage = stage;
var _effect = scr_states_calc_psy_effect_multiplier(id);
__dsDebuggerMapClear(_data);

with (o_player)
{
    ds_map_add(_data, "Weapon_Damage", 5 * _stage * _effect);
    ds_map_add(_data, "CRT", 2 * _stage * _effect);
    ds_map_add(_data, "Lifesteal", 2 * _stage * _effect);
    ds_map_add(_data, "Magic_Power", 5 * _stage * _effect);
    ds_map_add(_data, "Miracle_Chance", 2 * _stage * _effect);
}
