event_inherited();

if (audio_is_playing(snd_main_theme))
    audio_stop_sound(snd_main_theme);

contentAreaWidth = 216;
contentAreaHeight = 55;
text = global.saveErrorText;
global.saveErrorText = "N/A";

with (acceptButton)
{
    text = ds_list_find_value(global.button_hover, 15);
    scr_guiLayoutOffsetUpdate(id, 134, 103);
}

instance_destroy(cancelButton);
cancelButton = -4;
scr_escapeButtonListRemove();
