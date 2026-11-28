depth = -y;
image_speed = 0;
image_index = random(image_number);

if (collision_point(x, y, o_shelf, 0, 1))
    instance_destroy();

if (place_meeting(x, y, o_torch))
    instance_destroy();
