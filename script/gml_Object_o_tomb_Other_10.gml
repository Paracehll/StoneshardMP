if (!is_execute)
{
    audio_play_sound(choose(snd_tomb_open_1, snd_tomb_open_2), 4, 0);
    image_index = 1;
    scr_set_hl();
    
    with (o_player)
        scr_create_ghost_placefree(other.ghostChance);
    
    with (scr_guiAnimation(coffinsmoke))
        isBlockActions = false;
}

event_inherited();
