if (image_speed != 0)
{
    audio_play_sound(snd_kindle_fire, 4, 0);
    image_speed = 0;
    image_index = 0;
}
else
{
    image_speed = 0.8;
    audio_play_sound(snd_kindle_fire_off, 4, 0);
}
