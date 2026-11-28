function scr_actionsLogGetNameSkill(arg0, arg1 = "N/A", arg2 = -1, arg3 = "N/A", arg4 = true)
{
    if (arg1 == "N/A")
        arg1 = scr_id_get_name(arg0);
    
    arg1 = scr_actionsLogGetSymbol("openQuote") + arg1 + scr_actionsLogGetSymbol("closeQuote");
    
    if (arg4)
    {
        if (arg3 == "N/A")
            arg3 = "~cy~";
        
        arg1 = scr_colorTextStringColorTagApply(arg1, arg3);
    }
    
    return arg1;
}
