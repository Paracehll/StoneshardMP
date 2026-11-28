function scr_intoxication_change(arg0)
{
    with (o_player)
    {
        if (arg0 > 0)
            arg0 *= (1 - (Toxicity_Resistance / 100));
        
        scr_atr_incr("Intoxication", arg0);
        
        if (scr_atr("Intoxication") > 100)
            scr_atr_set("Intoxication", 100);
    }
}
