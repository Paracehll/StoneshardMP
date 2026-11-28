function scr_delay_move_grid()
{
    with (instance_create_depth(x, y, 0, o_delayed_move_grid))
        target = other.id;
    
    with (o_player)
        context_target_id = other.id;
}
