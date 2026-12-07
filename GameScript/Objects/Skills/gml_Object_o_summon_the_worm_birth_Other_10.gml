if (!is_execute)
{
    if (instance_exists(owner))
    {
        var _id = id;
        xx = owner.skill_summon_x;
        yy = owner.skill_summon_y;
        is_execute = true;
        
        with (owner)
            scr_pure_damage(_id, id, 0.03 * max_hp);
        
        scr_enemy_summon(xx + 13, yy + 13, 7416, 8712, owner);
    }
}
