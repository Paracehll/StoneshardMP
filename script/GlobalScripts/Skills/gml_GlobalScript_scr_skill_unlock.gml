function scr_skill_unlock()
{
    for (var i = 0; i < argument_count; i++)
    {
        with (argument[i])
            is_lock = false;
    }
}
