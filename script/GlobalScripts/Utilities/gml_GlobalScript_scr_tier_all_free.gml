function scr_tier_all_free()
{
    with (o_skill_category)
    {
        is_lock = false;
        
        for (var i = 0; i < array_length(skill); i++)
        {
            if (!is_string(skill[i]))
            {
                with (skill[i])
                    is_lock = false;
            }
        }
    }
}
