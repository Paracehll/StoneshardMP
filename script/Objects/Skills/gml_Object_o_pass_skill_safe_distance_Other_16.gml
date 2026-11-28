event_inherited();
__dsDebuggerMapClear(data);
var _enemy_count = scr_enemy_count_player(5);

if (_enemy_count)
{
    ds_map_add(data, "Pyromantic_Power", 5 * _enemy_count);
    ds_map_add(data, "Miracle_Chance", 3 * _enemy_count);
}
