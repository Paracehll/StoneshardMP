sprite_index = s_torch;
image_index = 0;
image_speed = 0;

if (sound_id != -4)
{
    audio_stop_sound(sound_id);
    sound_id = -4;
}

if (light != -4)
{
    instance_destroy(light);
    light = -4;
}
