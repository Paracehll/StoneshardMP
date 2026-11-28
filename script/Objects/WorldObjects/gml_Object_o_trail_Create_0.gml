depth = 179;
alarm[0] = room_speed * 4;

if (collision_circle(x, y, 5, object_index, 0, 1))
    instance_destroy();
