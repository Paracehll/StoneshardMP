if (scr_atr("AP"))
{
    scr_atr_incr("AP", -1);
    scr_atr_incr(attributeKey, 1);
    scr_atr_calc(5376);
    
    with (o_character_panel)
        event_user(10);
    
    with (o_skill_ico)
        event_user(1);
}
