function scr_he_from(arg0)
{
    if (variable_instance_exists(arg0, "he_from"))
        return arg0.he_from;
    
    return arg0.owner;
}
