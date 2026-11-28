if (!is_execute && instance_exists(owner) && instance_exists(target))
{
    xx = owner.skill_summon_x;
    yy = owner.skill_summon_y;
    is_execute = true;
    
    with (scr_enemy_summon(xx, yy, 3824, 8312, owner, 1, true))
        isSummoning = true;
}
