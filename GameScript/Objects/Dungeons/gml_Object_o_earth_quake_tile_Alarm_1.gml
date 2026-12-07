scr_skill_destroy_carpet();
visible = true;
image_speed = 1;

with (instance_create_depth(x, y, 0, o_earthquake_craks))
    target = other.id;
