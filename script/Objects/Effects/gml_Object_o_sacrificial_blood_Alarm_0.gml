col = make_colour_rgb(191, 0, 0);
audio_play_sound(snd_blood_sacrifice_spell, 4, 0);
var img_speed = 1;
var s_index = 160;

with (owner)
    diss = -200 - random(50);

with (owner)
    scr_guiAnimation_ext(x, y, s_index, 1, img_speed, 0, 16777215);

alarm[1] = 4;
