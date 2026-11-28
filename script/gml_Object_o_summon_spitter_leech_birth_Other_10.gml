if (!is_execute && instance_exists(owner))
{
    xx = owner.skill_summon_x;
    yy = owner.skill_summon_y;
    is_execute = true;
    scr_enemy_summon(xx + 13, yy + 13, 8917, 14057, owner);
}
