function scr_tier_free()
{
    for (var i = 0; i < argument_count; i++)
    {
        with (argument[i])
        {
            is_lock = false;
            
            for (var j = 0; j < array_length(skill); j++)
            {
                if (!is_string(skill[j]))
                {
                    with (skill[j])
                        is_lock = false;
                }
            }
        }
    }
}
