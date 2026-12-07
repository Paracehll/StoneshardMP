event_inherited();
depth = -12700;
owner = -4;
drawText = true;
drawAddText = false;
text = "N/A";
addText = "N/A";
textColor = make_color_rgb(165, 165, 165);
addTextColor = make_colour_rgb(149, 121, 106);
contentAreaX = 26;
contentAreaY = 26;
contentAreaWidth = 256;
contentAreaHeight = 55;
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
block_gui = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
acceptButton = scr_guiCreateInteractive(id, 5801, depth - 1, 103, 103);
cancelButton = scr_guiCreateInteractive(id, 5801, depth - 1, 205, 103);

with (acceptButton)
{
    owner = other.id;
    par_event = 0;
    text = ds_list_find_value(global.skill_menu, 10);
    alarm[1] = 5;
}

with (cancelButton)
{
    owner = other.id;
    par_event = 1;
    text = ds_list_find_value(global.skill_menu, 11);
    alarm[1] = 5;
}

scr_escapeButtonListAdd(id, 1);
instance_destroy(o_gui_context);
