if (turns_left && instance_exists(target) && instance_exists(owner))
{
    with (owner)
    {
        if (scr_skill_attack("dagger"))
            other.hit += (is_deal_damage > 0);
        
        scr_hit_deformation(other.target, 5660);
        scr_atr_calc(id);
    }
    
    if (instance_exists(target))
    {
        if (target.HP <= 0)
        {
            event_user(1);
            event_inherited();
        }
    }
    
    alarm[0] = 5;
}
else
{
    event_user(1);
    event_inherited();
}

turns_left--;
