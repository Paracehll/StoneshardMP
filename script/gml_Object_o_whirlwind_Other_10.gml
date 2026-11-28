if (!instance_exists(o_b_whirlwind))
{
    scr_effect_create(944, 1);
}
else
{
    with (o_b_whirlwind)
    {
        attacker_target = other.target;
        event_user(4);
        
        if (stage <= 0)
            other.destroy_after_hit = true;
    }
}
