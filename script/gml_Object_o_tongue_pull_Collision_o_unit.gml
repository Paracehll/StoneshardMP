if (other.id == target && !is_execute)
{
    if (point_distance(x, y, target_x, target_y) < 13)
    {
        sprite_start = 1882;
        sprite_mid = 4000;
        sprite_end = 1072;
        is_execute = true;
        alarm[3] = 20;
        _image_index = 0;
        x = target.x;
        speed = 0;
        scr_audio_play_at(152);
    }
}
else if (other.id == owner && is_execute == 2)
{
    instance_destroy();
}
