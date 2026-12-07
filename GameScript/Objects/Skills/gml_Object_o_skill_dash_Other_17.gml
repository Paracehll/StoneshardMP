event_inherited();

if (!is_enemy_skill)
{
    var _count = scr_enemy_count_player(1);
    range = max(2, range - _count);
}
