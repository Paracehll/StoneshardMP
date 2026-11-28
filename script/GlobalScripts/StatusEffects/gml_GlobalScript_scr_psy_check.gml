function scr_psy_check()
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    with (o_player)
    {
        scr_psy_change("SanitySituational", Sanity_Change, "sanity_change");
        scr_psy_change("MoraleSituational", Morale_Change, "morale_change");
        Sanity_Change = 0;
        Morale_Change = 0;
        scr_psy_set("MoraleTemporary", Temporary_Morale, "temporary_reset");
        Temporary_Morale = 0;
    }
}
