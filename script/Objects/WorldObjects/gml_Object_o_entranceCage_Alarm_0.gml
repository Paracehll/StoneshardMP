if (scr_globaltile_dungeon_get("cageOpend") < 0)
{
    image_speed = 1;
    audio_play_sound(snd_crypt_T1_enter01_hl_cage, 4, 0);
    scr_globaltile_dungeon_set("cageOpend", 0);
}
else
{
    image_index = image_number - 1;
}
