event_inherited();

with (o_checkbox)
    event_user(1);

with (o_music_slider)
    event_user(0);

ini_open("settings.ini");
ini_write_real("sound", "mute background", global.gain_mute_background);
ini_write_real("sound", "master gain", global.gain);
ini_write_real("sound", "music gain", global.gain_music);
ini_write_real("sound", "sfx gain", global.gain_sfx);
ini_write_real("sound", "dialogue gain", global.gain_dialog);
ini_write_real("sound", "ambience gain", global.gain_ambience);
ini_close();
global.gain_special = global.gain_sfx;
global.gain_special_music = global.gain_music;
