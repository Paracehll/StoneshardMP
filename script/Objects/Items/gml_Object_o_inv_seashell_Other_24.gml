audio_play_sound(snd_seashell_open, 1, 0);

if (scr_chance_value(2))
{
    scr_inventory_change_item(5126, guiParent, false);
    
    with (o_player)
        scr_guiAnimation_ext(x, y, 33);
}

event_inherited();
