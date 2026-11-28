function scr_actionsLogGetNameItem(arg0, arg1 = "N/A", arg2 = -1, arg3 = "N/A", arg4 = true)
{
    if (arg1 == "N/A")
        arg1 = scr_loot_name(arg0);
    
    if (arg4)
    {
        if (arg3 == "N/A")
            arg3 = scr_actionsLogGetItemColorTag(scr_loot_color(arg0));
        
        arg1 = scr_colorTextStringColorTagApply(arg1, arg3);
    }
    
    return arg1;
}
