event_inherited();

if (is_open)
{
    if (save_counter < 3)
    {
        save_counter++;
    }
    else
    {
        save_counter = 1;
        var _is_complete = false;
        var _target = -4;
        
        if (scr_chance_value(math_round(75 * ((owner.Magic_Power + owner.Electromantic_Power) / 100))))
        {
            with (o_enemy)
            {
                if (is_visible() && (is_hostile || state == "attack" || state == "search" || state == "alarm"))
                {
                    if (!scr_instance_exists_in_list(4934))
                    {
                        var _impulse = scr_instance_exists_in_list(9587);
                        
                        if (!_impulse)
                        {
                            scr_effect_create(4934, 3, id, id);
                        }
                        else
                        {
                            with (_impulse)
                                scr_modifer_duration_change(6);
                        }
                        
                        _is_complete = true;
                        break;
                    }
                    else
                    {
                        _target = id;
                    }
                }
            }
        }
        
        if (!_is_complete)
        {
            with (_target)
            {
                with (scr_instance_exists_in_list(4934))
                    scr_modifer_duration_change(3);
                
                with (scr_instance_exists_in_list(9587))
                    scr_modifer_duration_change(3);
            }
        }
    }
}
