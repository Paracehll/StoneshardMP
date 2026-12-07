function scr_takeTrap()
{
    action = "Take_Trap";
    
    if (scr_tile_distance(5376, id) <= 1)
    {
        event_user(10);
    }
    else
    {
        interract_event = 10;
        scr_delay_move_grid();
    }
}
