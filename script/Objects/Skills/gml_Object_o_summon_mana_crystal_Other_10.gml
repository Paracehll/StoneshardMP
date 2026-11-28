if (!is_execute && instance_exists(owner))
{
    xx = point.x;
    yy = point.y;
    is_execute = true;
    
    with (scr_enemy_summon(xx, yy, 2699, 12306, owner, 1, true))
        is_crit = other.is_crit;
    
    if (is_crit)
        scr_skill_call_passive(1244, owner);
}
