event_inherited();

if (damage != 0 && attacker == owner)
{
    duration++;
    
    with (owner)
    {
        with (scr_instance_exists_in_list(6092))
            duration++;
    }
}
