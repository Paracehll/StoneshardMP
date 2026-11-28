event_inherited();

if (alarm[10])
    exit;

if (use_count == 1)
{
    target = 6999;
    event_user(1);
}
else if (!o_player.is_moving)
{
    target = -4;
    main_target = collision_point(mouse_x, mouse_y, target_group, 0, 0);
    
    if (main_target && scr_tile_distance(main_target, 5376) <= range)
    {
        use_count--;
        
        with (main_target)
            event_user(4);
    }
    else
    {
        main_target = -4;
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
        
        with (o_player)
            lock_movement = false;
    }
    
    alarm[10] = 10;
}
