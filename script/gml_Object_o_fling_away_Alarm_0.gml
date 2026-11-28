if (instance_exists(owner) && instance_exists(target))
{
    var hit;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        Stun_Chance += 66;
        Stagger_Chance += 99;
        Knockback_Chance = 0;
        hit = scr_skill_attack();
    }
    
    if (hit)
    {
        if (scr_chance_value(133 - target.Knockback_Resistance))
            scr_cast_knockback(owner, target, 2);
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
