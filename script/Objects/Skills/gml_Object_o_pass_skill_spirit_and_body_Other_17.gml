if (is_open && instance_exists(o_player))
    ds_map_add(data, "Fatigue_Gain", 10);

event_inherited();
