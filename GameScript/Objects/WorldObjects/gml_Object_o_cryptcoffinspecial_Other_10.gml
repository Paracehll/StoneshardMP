if (!is_execute)
{
    audio_play_sound(choose(snd_tomb_open_1, snd_tomb_open_2), 4, 0);
    var sprite = __asset_get_index(sprite_get_name(sprite_index) + "_open");
    
    if (sprite_exists(sprite))
        sprite_index = sprite;
    
    scr_set_hl();
    achivmentTombRaider("TombRaiderTombs");
}

event_inherited();
