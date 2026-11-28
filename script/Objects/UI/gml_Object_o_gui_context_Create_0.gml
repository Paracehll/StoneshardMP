event_inherited();
startScreenMouseX = scr_screenX(mouse_x);
startScreenMouseY = scr_screenY(mouse_y);
context_name = __dsDebuggerListCreate();
context_desc = __dsDebuggerListCreate();
interact_id = -4;
size = 0;
yy = (scr_stringGetHeight(" ") / 2) + 6;
alarm[0] = 1;
image_speed = 0;
height = 0;
width = 44;
contract_number = [];

with (o_nameplate)
    instance_destroy();

scr_escapeButtonListAdd();
block_gui = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850, depth + 1);
