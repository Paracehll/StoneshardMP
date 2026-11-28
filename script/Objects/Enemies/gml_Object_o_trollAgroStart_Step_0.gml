if (instance_place(x, y, o_player))
{
    if (alarm[1] < 0 && !throllAltStart)
    {
        alarm[1] = room_speed * 3;
        
        with (o_ancientTroll)
            scr_camera_set_target(id);
    }
}
