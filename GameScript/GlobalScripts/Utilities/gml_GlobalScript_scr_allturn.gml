function scr_allturn(arg0 = global.TurnDelay)
{
    scr_global_turn();
    
    with (o_player)
    {
        if (path && arg0 > 1)
            arg0 = 4;
        
        alarm[1] = arg0;
        lock_movement = true;
    }
}
