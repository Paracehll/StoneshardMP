event_inherited();

with (target)
    ds_list_add(lock_turn, true);

with (target)
    ds_map_add(other.data, "EVS", -200);
