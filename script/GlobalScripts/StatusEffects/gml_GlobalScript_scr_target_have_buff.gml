function scr_target_have_buff(arg0, arg1)
{
    with (arg0)
    {
        if (scr_instance_exists_in_list(arg1))
            return true;
    }
    
    return false;
}
