function scr_hunger_incr(arg0, arg1 = 1)
{
    var dur = 0;
    var value = scr_atr("Hunger") + arg0;
    
    if (value < 0)
        dur = min(abs(value), 40);
    
    scr_atr_incr("Hunger", arg0);
    
    if (dur > 0 && !instance_exists(o_db_nause))
    {
        if (!instance_exists(o_db_hunger0))
            scr_effect_create(6028, max(1, dur * 5), 5376, 5376, arg1);
        else
            scr_effect_create(5915, 1);
    }
}
