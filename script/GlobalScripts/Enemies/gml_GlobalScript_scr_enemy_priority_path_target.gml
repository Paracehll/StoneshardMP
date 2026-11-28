function scr_enemy_priority_path_target(arg0, arg1, arg2 = false)
{
    with (o_path_target)
        instance_destroy();
    
    arg0 = clamp(arg0, 26, room_width - 26);
    arg1 = clamp(arg1, 26, room_height - 26);
    
    if (!is_simple)
    {
        if (!scr_tile_mark_get_instance(arg0, arg1) || state == "flee")
        {
            target = instance_create_depth(arg0, arg1, 0, o_path_target);
            
            if (arg2)
                scr_enemy_turn(true, [arg0, arg1]);
            else
                scr_enemy_turn(true);
        }
    }
    else
    {
        target = instance_create_depth(arg0, arg1, 0, o_path_target);
        scr_enemy_turn(true, [arg0, arg1]);
    }
}
