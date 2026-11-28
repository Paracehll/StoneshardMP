event_inherited();
ini_open("settings.ini");
ini_section_delete("sound");
ini_close();

with (o_music_slider)
{
    positionPercent = 1;
    event_user(1);
}

event_user(3);
