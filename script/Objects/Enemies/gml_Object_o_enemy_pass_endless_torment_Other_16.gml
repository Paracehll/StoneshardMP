event_inherited();
var _is_ally, _is_enemy;

with (owner)
{
    _is_enemy = scr_enemy_count_around(VSN, false, true, false, id, false, true);
    _is_ally = scr_enemy_find_ally_target(false, false, VSN, false, true, true);
}

if (instance_exists(owner))
{
    if (_is_ally && _is_enemy)
        scr_pure_damage(id, owner, 0.03 * owner.max_hp, true, "N/A", "N/A", 0);
    else if (!_is_enemy && _is_ally && (owner.state != "idle" && owner.alarmPercent >= 50))
        scr_pure_damage(id, owner, 0.09 * owner.max_hp);
}
