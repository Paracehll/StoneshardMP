if (other.id == target && !is_execute)
{
    if (point_distance(x, y, target_x, target_y) < 13)
    {
        sprite_start = 1739;
        sprite_mid = 13849;
        sprite_end = 13535;
        scr_audio_play_at(308);
        is_execute = true;
        alarm[3] = 63;
        _image_index = 0;
        x = target.x;
    }
}
else if (other.id == owner && is_execute == 2)
{
    instance_destroy();
}
