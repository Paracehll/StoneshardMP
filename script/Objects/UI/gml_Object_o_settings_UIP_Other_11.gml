event_inherited();
ini_open("UIPlus.ini");
ini_section_delete("settings");
ini_close();

with (o_UIP_speedslider_gain)
    positionPercent = 1;

with (o_UIP_speedslider_other)
    positionPercent = 4;

with (o_mainMenuNavContainer)
    event_user(15);

event_user(3);
