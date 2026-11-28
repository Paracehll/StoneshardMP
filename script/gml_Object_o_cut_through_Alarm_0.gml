if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6067, owner);
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        scr_skill_attack("axe");
    }
    
    with (target)
    {
        if (HP <= 0)
            scr_blood_emit(23, 10 + random(5), 30, part_order);
    }
}

event_inherited();
