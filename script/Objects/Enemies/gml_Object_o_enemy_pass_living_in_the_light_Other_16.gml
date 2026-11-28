event_inherited();
var _owner = owner;
var _enemy_count = 0;

with (o_enemy)
{
    if (id != _owner && scr_instance_exists_in_list(2029) && scr_enemy_vision_check(id, _owner))
        _enemy_count++;
}

if (_enemy_count)
{
    scr_temp_incr_atr("Damage_Received", -33 * _enemy_count, 1, _owner, _owner);
    scr_temp_incr_atr("Lifesteal", 13 * _enemy_count, 1, _owner, _owner);
}
