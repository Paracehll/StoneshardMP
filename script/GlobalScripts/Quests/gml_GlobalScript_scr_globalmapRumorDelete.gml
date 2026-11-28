function scr_globalmapRumorDelete(arg0, arg1)
{
    if (scr_globalmapRumorExists(arg0, arg1))
    {
        scr_globaltile_delete("RumorKey", arg0, arg1);
        scr_globaltile_delete("RumorTitleKey", arg0, arg1);
        scr_globaltile_delete("RumorDescriptionKey", arg0, arg1);
        scr_globaltile_delete("RumorMarkKey", arg0, arg1);
    }
}
