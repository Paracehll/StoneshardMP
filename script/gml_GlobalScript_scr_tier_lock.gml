function scr_tier_lock()
{
    for (var i = 0; i < argument_count; i++)
    {
        with (argument[i])
        {
            is_lock = true;
            
            for (var j = 0; j < array_length(skill); j++)
            {
                with (skill[j])
                    is_lock = true;
            }
        }
    }
}
