event_inherited();
history_list = __dsDebuggerListDestroy(history_list);

with (o_cutscene_controller)
    event_user(1);

with (o_floor_target)
    alarm[2] = 5;
