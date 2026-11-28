if (!is_execute && instance_exists(owner))
{
    xx = owner.skill_summon_x;
    yy = owner.skill_summon_y;
    is_execute = true;
    
    with (scr_enemy_summon(xx + 13, yy + 13, 2431, 3649, owner))
        isSummoning = true;
}
