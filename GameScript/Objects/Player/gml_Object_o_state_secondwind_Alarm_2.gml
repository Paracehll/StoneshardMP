event_inherited();
scr_random_speech("second_wind");
save_counter = 0;
stage = 0.2;
var _effect = scr_states_calc_psy_effect_multiplier(id);
var _data = data;
var _name = scr_actionsLogGetName(id);

with (o_player)
{
    other.stage *= _effect;
    __dsDebuggerMapClear(_data);
    ds_map_add(_data, "max_hp_res", 3 * _effect);
    ds_map_add(_data, "max_mp_res", 3 * _effect);
    scr_restore_hp(id, max_hp * other.stage, _name);
    scr_restore_mp(id, max_mp * other.stage, _name);
    var _buffs_count = ds_list_size(buffs);
    var i = _buffs_count - 1;
    
    while (i >= 0)
    {
        var buff = ds_list_find_value(buffs, i);
        
        if (instance_exists(buff))
        {
            if (buff.buff_type == 5903)
            {
                with (buff)
                    instance_destroy();
            }
        }
        
        i--;
    }
}
