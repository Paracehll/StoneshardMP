function scr_unitTurnNext(arg0 = 1)
{
    if (global.Upspeed)
        arg0 = 1;
    
    with (o_player)
        alarm[4] = arg0;
}
