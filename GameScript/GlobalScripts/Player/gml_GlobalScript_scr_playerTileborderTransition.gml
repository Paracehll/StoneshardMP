function scr_playerTileborderTransition()
{
    with (o_tile_transition)
    {
        if (grid_x == o_player.grid_x && grid_y == o_player.grid_y)
        {
            other.path = -1;
            
            with (o_inv_switch)
                alarm[2] = 5;
            
            event_perform(ev_alarm, 5);
            scr_smoothRoomChange(target, [4]);
        }
    }
}
