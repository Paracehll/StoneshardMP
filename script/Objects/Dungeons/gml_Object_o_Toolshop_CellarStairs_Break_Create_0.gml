event_inherited();

if (scr_dialogue_complete("brynnHuntEnter00"))
{
    image_index = image_number - 1;
    image_speed = 0;
}
else
{
    alarm[0] = 1;
    scr_audio_play_at(2575);
}

depth = -y + 20;
