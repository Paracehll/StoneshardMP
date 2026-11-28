function scr_psy_pessimism_delay(arg0)
{
    if (!instance_exists(o_state_pessimism))
        exit;
    
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    if (arg0 < 1)
        exit;
    
    scr_random_speech("pessimism_delay", 100, 5376, true);
    var _delay = arg0 * 90;
    scr_psy_delay_imm("Pessimism", _delay, _delay, true);
}
