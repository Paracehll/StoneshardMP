if (!is_created && instance_exists(owner))
{
    is_created = true;
    target = scr_tile_get_instance(xx, yy, 0, 0);
    var dur = 10;
    
    if (is_crit)
        dur *= max(1, owner.Miracle_Power / 100);
    
    scr_temp_incr_atr("Fire_Resistance", math_round((-5 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100), dur, target, target);
    Fire_Damage = 14 * (1 + (owner.Pyromantic_Power / 100));
    event_inherited();
    scr_skill_damage();
    
    if (scr_chance_value((40 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100))
    {
        dur = choose(2, 3);
        
        if (is_crit)
            dur *= max(1, owner.Miracle_Power / 100);
        
        scr_effect_create(5912, dur, target, owner);
    }
    
    scr_temp_incr_atr("Pyromantic_Power", 15, 3, owner, owner);
    
    with (o_pass_skill_excess_heat)
    {
        target = other.target;
        event_user(3);
    }
}
