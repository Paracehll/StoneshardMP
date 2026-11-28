function scr_actionsLogGetNameModifier(arg0, arg1 = "N/A", arg2 = -1, arg3 = "N/A", arg4 = true)
{
    if (arg1 == "N/A")
        arg1 = scr_id_get_name(arg0);
    
    arg1 = scr_actionsLogGetSymbol("openQuote") + arg1 + scr_actionsLogGetSymbol("closeQuote");
    
    if (arg4)
    {
        if (arg3 == "N/A")
        {
            if (object_is(arg2, 6050) || object_is(arg2, 1526))
                arg3 = "~lg~";
            else if (object_is(arg2, 5902) || object_is(arg2, 347))
                arg3 = "~lr~";
            else
                arg3 = "~w~";
        }
        
        arg1 = scr_colorTextStringColorTagApply(arg1, arg3);
    }
    
    return arg1;
}
