event_inherited();
scr_random_speech("panic");
var _data = data;

with (o_player)
{
    scr_restore_mp(id, max_mp * 0.3, scr_actionsLogGetName(other.id));
    __dsDebuggerMapClear(_data);
    ds_map_add(_data, "VSN", -max(VSN - 6, 0));
}

panicBaseStatsUpdate();
