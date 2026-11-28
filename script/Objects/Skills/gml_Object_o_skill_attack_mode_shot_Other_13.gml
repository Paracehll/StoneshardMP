if (is_player(owner) && instance_is(target, 3804))
    target = scr_player_enemy_target_validate(target, range);

with (o_player)
{
    var _target = scr_projectile_target(other.target.x, other.target.y, other.target);
    
    if (_target.object_index != o_attacked_target)
        _target = scr_shoot_target_miss(other.target, id);
    
    if (!scr_throw(_target, true, other.target))
    {
        if (instance_exists(_target))
        {
            if (_target.object_index == o_attacked_target)
            {
                with (_target)
                    alarm[0] = 1;
            }
        }
    }
    else
    {
        scr_skill_call_buff(5929, id);
    }
}

with (o_aoe_range)
    is_change = false;
