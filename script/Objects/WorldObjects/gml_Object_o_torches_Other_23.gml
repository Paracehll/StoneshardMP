sprite_index = s_torch_lit;
image_index = irandom(image_number - 1);
image_speed = 1;
is_lock = true;

if (sound_id == -4 && sound_index != -4)
    sound_id = scr_audio_play_at_loop(sound_index, 104, 0);

if (light == -4)
{
    light = scr_light_constructor(x, y, 0, 9484);
    light.light_radius = 6;
    light_from_grid = false;
}
