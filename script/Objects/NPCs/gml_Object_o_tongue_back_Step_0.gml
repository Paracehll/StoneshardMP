depth = -y - 104;
speed = 10;

if (is_execute)
    speed = 0;
else if (!instance_exists(target))
    instance_destroy();
