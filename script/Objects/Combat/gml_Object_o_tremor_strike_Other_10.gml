if (instance_exists(owner) && instance_exists(target))
{
    var hit = 0;
    scr_animationCreate(x, y, choose(1551, 1552, 1554, 1555), -y + 18);
    
    if (target.object_index != o_skill_aoe_zone)
    {
        with (owner)
        {
            hit = scr_skill_attack();
            
            with (other.target)
                diss += 100;
            
            scr_atr_calc_combat();
        }
        
        if (hit)
        {
            scr_skill_create_impact(target.x, target.y);
            
            with (o_enemy_pass_bestial_rage)
            {
                if (owner == other.owner)
                {
                    if (Rage_Scale < 100)
                    {
                        Rage_Scale += 3;
                        event_user(3);
                    }
                }
            }
        }
    }
}
