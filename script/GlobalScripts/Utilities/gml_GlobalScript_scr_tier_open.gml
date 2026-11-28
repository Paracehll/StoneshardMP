function scr_tier_open(arg0)
{
    with (o_skill_category)
    {
        if (text == arg0)
        {
            is_open = true;
            
            for (var i = 0; i < array_length(skill); i++)
            {
                if (!is_string(skill[i]))
                {
                    with (skill[i])
                    {
                        is_open = true;
                        can_learn = true;
                        event_user(6);
                        
                        with (owner)
                            event_user(0);
                    }
                }
            }
            
            break;
        }
    }
}
