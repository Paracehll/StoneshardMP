instance_destroy(loading);
__show_debug_message("[GAME LOADER] TOTAL TIME ELAPSED: " + string(get_timer() - timer));
parameters_execute();
room_goto_next();
