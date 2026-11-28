if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6069, owner);
    var hit;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        hit = 0;
        
        if (scr_skill_attack("dagger"))
            hit = is_deal_damage;
    }
    
    if (hit)
    {
        with (target)
        {
            if (scr_instance_exists_in_list(6043) || scr_instance_exists_in_list(5965))
                scr_effect_create(5948, 10, id, other.owner);
        }
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
