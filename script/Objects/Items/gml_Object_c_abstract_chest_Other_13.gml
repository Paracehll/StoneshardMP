if (!is_lock && image_speed == 0 && !instance_exists(o_container_parent))
{
    image_speed = 0.5;
    scr_noise_produce(scr_noise_container(id), grid_x, grid_y);
    
    if (!is_execute)
    {
        is_execute = true;
        alarm[1] = 8;
        is_lock = false;
        scr_characterStatsUpdateAdd("openedChests", 1);
        scr_characterStatsUpdateAdd("openedContainers", 1);
    }
    else
    {
        event_user(5);
    }
}
