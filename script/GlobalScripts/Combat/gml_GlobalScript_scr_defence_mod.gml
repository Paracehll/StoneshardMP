function scr_defence_mod(arg0, arg1, arg2)
{
    if (is_player(arg0))
    {
        with (o_perks)
        {
            attacker = other.id;
            attack_result = arg2;
            event_user(2);
            attacker = -4;
            attack_result = "";
        }
    }
    
    with (o_skill_passive)
    {
        if (is_open && owner == arg0)
        {
            damage = arg1;
            attacker = other.id;
            attack_result = arg2;
            event_user(4);
            attack_result = "";
            damage = 0;
            attacker = -4;
        }
    }
}
