if (return_camera)
    scr_cutscene_reset_camera();

is_dialog = false;
__dsDebuggerMapClear(dialog_actions_map);
__dsDebuggerListClear(dialog_list);

with (o_floor_target)
    alarm[2] = 5;
