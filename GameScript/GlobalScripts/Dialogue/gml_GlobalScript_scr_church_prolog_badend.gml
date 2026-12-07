function scr_church_prolog_badend()
{
    with (o_vampire_archont)
    {
        with (o_enemy)
            HP = 0;
        
        with (o_controller)
            event_user(1);
        
        with (scr_enemy_summon(x, y, 3876, 7696, id))
            scr_collision_clear(o_controller.newgrid, x / 26, (y / 26) + 1);
    }
    
    with (o_churchorb_full)
        alarm[0] = 1;
    
    with (o_camera)
        alarm[0] = room_speed * 2;
    
    with (o_tutorial_controller)
        state = 30;
    
    with (o_churchdoor)
    {
        instance_destroy();
        instance_create_depth(x, y, 0, o_p_church_closeddoor);
        scr_mpgrid_add_ext(grid_x, grid_y);
        scr_mpgrid_add_ext(grid_x, grid_y + 1);
        scr_mpgrid_add_ext(grid_x + 1, grid_y - 1);
        scr_mpgrid_add_ext(grid_x - 1, grid_y - 1);
    }
}
