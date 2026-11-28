scr_guiContainerInit();
depth = -12400;
font_type = global.f_digits;
page_number = 0;
line_height = -1;
image_array = [];

with (o_floor_target)
    can_move = false;

scr_guiLayoutOffsetUpdate(id, global.cameraWidth / 2, global.cameraHeight / 2);
scr_adaptiveCloseButtonCreate(id, depth - 1, 241, -151);
block_gui = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);

with (o_modificatorsMenu)
{
    bookActive = true;
    event_user(1);
}

scr_escapeButtonListAdd();
sheet = 1;
alarm[0] = 1;
