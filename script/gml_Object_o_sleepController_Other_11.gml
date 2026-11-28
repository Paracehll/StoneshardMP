instance_destroy(c_state);
scr_lifeParamsUpdate(sleepHours, 0, 0, 1, 0, 1, 0, 0, 0.5, 0.5, 1, 1);
scr_hunger_change(6);
scr_thirsty_change(12);
scr_characterStatsUpdateAdd("timePrison", sleepHours * 120);
