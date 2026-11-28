if (!is_execute)
{
    sprite_index = choose(s_earthquake_01, s_earthquake_02, s_earthquake_03, s_earthquake_04);
    scr_camera_shake(random_range(2, 4) / (1 + (point_distance(x, y, global.cameraX + (global.cameraWidth / 2), global.cameraY + (global.cameraHeight / 2)) / 10)));
}
else
{
    instance_destroy();
}
