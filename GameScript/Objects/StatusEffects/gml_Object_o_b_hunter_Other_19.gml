event_inherited();

with (attacker_target)
{
    if (scr_instance_exists_in_list(5910))
    {
        other.stage += 1;
        
        with (other)
            event_user(5);
    }
}
