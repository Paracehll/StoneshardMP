if (!instance_exists(target))
    target = instance_create_depth(target_x, target_y, 0, o_attacked_target);

event_inherited();
image_alpha = lerp(image_alpha, 1, 0.3);
image_yscale = image_alpha;
image_angle = direction;
