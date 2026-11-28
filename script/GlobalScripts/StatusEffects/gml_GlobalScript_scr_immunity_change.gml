function scr_immunity_change(arg0)
{
    with (o_player)
    {
        var change = arg0;
        ds_map_replace(global.characterDataMap, "Immunity", scr_atr("Immunity") + change);
        var immunity = scr_atr("Immunity");
        
        if (immunity > 125)
            scr_atr_set("Immunity", 125);
        else if (immunity < 0)
            scr_atr_set("Immunity", 0);
    }
    
    Immunity = clamp(scr_atr("Immunity"), 0, 125);
}
