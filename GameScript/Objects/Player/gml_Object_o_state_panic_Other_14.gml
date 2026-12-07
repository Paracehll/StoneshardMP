duration -= 6;
var _enemy_count = 0;

with (o_enemy)
{
    if (visible && scr_isMobAgred(id))
        _enemy_count++;
}

if (_enemy_count)
    scr_psy_change("MoraleSituational", _enemy_count, "state_panic");

if (duration <= 0)
    instance_destroy();
