audio_play_sound(snd_ui_menu_start_game_st, 4, 0);

with (o_mainMenuNavContainer)
{
    with (permadeathCheckbox)
        event_user(1);
}

scr_smoothRoomChange(-4, [1]);
scr_loadingCreate(4019, ds_list_find_value(global.other_hover, 22));
