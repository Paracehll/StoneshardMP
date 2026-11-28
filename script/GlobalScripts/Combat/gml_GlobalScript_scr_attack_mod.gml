function scr_attack_mod(arg0, arg1, arg2, arg3)
{
    if (is_player())
    {
        if (argument[0].is_enemy)
        {
            with (o_perks)
            {
                target = arg0;
                attack_result = arg3;
                event_user(1);
            }
        }
    }
    
    with (o_skill_passive)
    {
        if (is_open && owner == other.id)
        {
            crit_attack = arg1;
            target = arg0;
            damage = arg2;
            attack_result = arg3;
            event_user(5);
            damage = 0;
            target = -4;
            crit_attack = false;
        }
    }
}
