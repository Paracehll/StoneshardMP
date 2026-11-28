if (!is_execute && instance_exists(owner))
{
    xx = owner.skill_summon_x;
    yy = owner.skill_summon_y;
    is_execute = true;
    
    with (owner)
    {
        if (!scr_instance_exists_in_list(2928))
            scr_effect_create(2928, 1, id, id);
    }
    
    with (scr_enemy_summon(xx + 13, yy + 13, 3593, 13558, owner))
        other.owner.tentacleId = id;
}
