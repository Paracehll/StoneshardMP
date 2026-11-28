if (scr_passive_skill_is_open(6503, target))
{
    if (is_player(target))
    {
        with (o_enemy)
        {
            if (visible && scr_instance_exists_in_list(5910))
                other.stage++;
        }
    }
    
    event_user(5);
}

if (!is_player(target))
{
    if (!target.is_shoot)
        duration = 0;
}

event_inherited();
