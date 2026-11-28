instance_create_depth(401, 372, 0, o_churchorb_1);
instance_create_depth(400, 356, 0, o_churchorb_2);

with (instance_create_depth(402, 360, 0, o_churchorb_full))
    light = other.light;

instance_destroy();
