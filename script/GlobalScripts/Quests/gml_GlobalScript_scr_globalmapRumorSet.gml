function scr_globalmapRumorSet(arg0, arg1, arg2, arg3 = "N/A", arg4 = "N/A", arg5 = "N/A")
{
    scr_globalmapRumorDelete(arg0, arg1);
    scr_globaltile_set("RumorKey", arg2, arg0, arg1);
    
    if (arg3 != "N/A")
        scr_globaltile_set("RumorTitleKey", arg3, arg0, arg1);
    
    if (arg4 != "N/A")
        scr_globaltile_set("RumorDescriptionKey", arg4, arg0, arg1);
    
    if (arg5 != "N/A")
        scr_globaltile_set("RumorMarkKey", arg5, arg0, arg1);
    
    scr_glmap_caravanAstarGridUpdate(arg0, arg1);
}
