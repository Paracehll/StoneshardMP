event_inherited();
var _name = scr_actionsLogGetName(id);

with (o_player)
{
    if (HP > 0)
    {
        var _hp_res = ds_map_find_value(other.data, "max_hp_res") / 100;
        var _mp_res = ds_map_find_value(other.data, "max_mp_res") / 100;
        scr_restore_hp(id, max_hp * _hp_res, _name);
        scr_restore_mp(id, max_mp * _mp_res, _name);
        scr_skill_change_KD(6423, -1);
    }
}

save_counter = max(save_counter - 1, 0);
