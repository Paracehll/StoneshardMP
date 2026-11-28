var _name = scr_actionsLogGetName(id);
event_inherited();

with (o_player)
{
    var _debuff_count = scr_delete_buff_type(5904);
    _debuff_count += scr_delete_buff_type(5903);
    scr_restore_mp(id, 0.1 * max_mp, _name);
    scr_fatigue_change(-1 * _debuff_count, true);
}
