function scr_passive_skill_is_open(arg0, arg1 = id, arg2 = false)
{
    if (instance_exists(arg1))
    {
        arg1 = arg1.id;
        
        with (arg0)
        {
            if (is_open && owner == arg1)
            {
                if (arg2)
                    return id;
                else
                    return true;
            }
        }
    }
    
    if (arg2)
        return -4;
    else
        return false;
}
