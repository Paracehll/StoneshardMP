function scr_player_cutscene_walk(arg0, arg1 = true, arg2 = undefined)
{
    with (instance_create_depth(x, y, 0, o_delayed_move_grid_cutscene))
    {
        completion_callback = arg2;
        is_stop_cutscene = arg1;
        target = arg0;
    }
}
