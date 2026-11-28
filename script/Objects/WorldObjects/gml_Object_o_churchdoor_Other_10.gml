if (image_index == 0)
{
    if (!audio_is_playing(sound_open))
        audio_play_sound(sound_open, 1, 0);
    
    image_speed = 0.25;
    is_execute = true;
    
    with (o_wall_up)
        depth -= 200;
    
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    scr_global_turn();
}
