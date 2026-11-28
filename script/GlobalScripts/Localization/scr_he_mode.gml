function scr_he_mode()
{
    if (!variable_global_exists("he_mode") || !is_string(global.he_mode))
        return 0;
    
    if (global.he_mode == "Bottom")
        return 1;
    
    if (global.he_mode == "Off")
        return 2;
    
    return 0;
}
