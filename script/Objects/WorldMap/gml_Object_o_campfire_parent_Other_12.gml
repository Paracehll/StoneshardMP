if (image_speed != 0)
{
    audio_play_sound(snd_kindle_fire_off, 4, 0);
    image_speed = 0;
    image_index = 0;
    scr_actionsLog("bonfireOff", [scr_actionsLogGetName(5376)]);
}
else
{
    audio_play_sound(snd_kindle_fire, 4, 0);
    image_speed = 0.8;
    scr_actionsLog("bonfireOn", [scr_actionsLogGetName(5376)]);
}

scr_allturn();
