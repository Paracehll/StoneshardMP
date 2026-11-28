if (instance_exists(owner) && instance_exists(target))
{
    var _target = target;
    
    with (owner)
    {
        scr_skill_attack();
        scr_hit_deformation(_target, 5660);
        
        with (_target)
        {
            if (!is_take_stun && !is_take_daze && !is_take_knockback)
            {
                scr_temp_incr_atr("Stun_Resistance", -9, 6, id, id);
                scr_temp_incr_atr("Knockback_Resistance", -9, 6, id, id);
            }
            
            with (scr_guiAnimation(1757, 1, 1, 0))
                scr_set_lt();
        }
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
