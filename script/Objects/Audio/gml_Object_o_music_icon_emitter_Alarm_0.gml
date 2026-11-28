if (instance_exists(owner) && owner.visible)
    instance_create_depth(x + irandom_range(-15, 15), y - irandom_range(15, 20), depth - 1, o_musicicon);

alarm[0] = irandom_range(15, 40);
