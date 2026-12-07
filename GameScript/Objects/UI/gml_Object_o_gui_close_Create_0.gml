event_inherited();
macroKey = 28;
alarm[1] = 5;

if (room == global.mainMenuRoom)
{
    pre_click_snd = 1191;
    enter_snd = 1172;
}
else
{
    pre_click_snd = 1181;
    enter_snd = -4;
}

drawHover = false;
hoverText = ds_list_find_value(global.button_hover, 22);
