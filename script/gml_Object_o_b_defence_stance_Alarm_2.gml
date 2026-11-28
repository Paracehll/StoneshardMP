if (!is_load)
{
    stage = 1;
    
    if (scr_shield_get_weight() == "Heavy")
        stage = 2;
    
    scr_skill_call_passive(6520, owner);
    event_user(11);
}

event_inherited();
