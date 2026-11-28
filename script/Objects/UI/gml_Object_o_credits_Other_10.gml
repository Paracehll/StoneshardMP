if (!instance_exists(o_black_overlay))
{
    scr_guiCreateSimple(global.guiBaseContainerVisible, 4019);
    audio_sound_gain(global.credits_music, 0, 1000);
    alarm[0] = room_speed;
}
