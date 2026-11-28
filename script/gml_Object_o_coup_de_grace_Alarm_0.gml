if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6069, owner);
    var hit;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        hit = scr_skill_attack("dagger");
    }
    
    if (hit)
    {
        if (target.HP < 1)
        {
            turn_change = false;
            scr_temp_incr_atr("CRT", 25, 4, owner, owner);
            scr_atr_calc(owner);
        }
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
