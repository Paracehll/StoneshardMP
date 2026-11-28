event_inherited();
event_perform_object(c_broken, ev_destroy, 0);

if (create_corpse)
    instance_create_depth(x, y, depth, o_campbed_used);
