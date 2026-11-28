event_inherited();

if (scr_passive_skill_is_open(6561, owner))
{
    var _enemy_count = scr_enemy_count_player(5);
    
    if (!_enemy_count)
    {
        if (can_scale_range)
            range++;
    }
}
