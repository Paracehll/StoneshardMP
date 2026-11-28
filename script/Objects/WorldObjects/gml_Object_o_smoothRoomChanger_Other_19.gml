event_user(3);

with (overlay)
    roomStartAlarm = room_speed * 2;

scr_saveDataMapDestroy();
scr_glmap_destroyGrid();
global.saveErrorText = ds_list_find_value(global.button_hover, 113);
roomNext = 283;
