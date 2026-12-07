global.is_load_game = false;

with (o_ui_button_generate)
    instance_destroy();

with (o_globalmap_controller)
    instance_destroy();

scr_glmap_destroyGrid();
scr_smoothRoomChange(global.mainMenuRoom);
instance_destroy();
