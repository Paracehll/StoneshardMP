var _hit = 0;
scr_animationCreate(x, y, choose(1551, 1552, 1554, 1555), -y + 18);

if (instance_exists(owner) && instance_exists(target))
{
    if (target.object_index != o_skill_aoe_zone)
    {
        with (main_owner)
        {
            _hit = scr_skill_attack();
            
            with (other.target)
                diss += 100;
            
            scr_atr_calc_combat();
        }
        
        if (_hit)
            scr_skill_create_impact(target.x, target.y);
    }
}
