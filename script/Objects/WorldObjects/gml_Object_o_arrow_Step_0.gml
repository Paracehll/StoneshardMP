if (!instance_exists(target))
    target = instance_create_depth(target_x, target_y, 0, o_attacked_target);

event_inherited();
diss /= 1.4;
image_alpha = lerp(image_alpha, 1, 0.2);
distance = point_distance(x, y, target_x, target_y);
relative_distance = (total_distance - distance) / total_distance;
yy = (-power(relative_distance, 2) + relative_distance) * 5;
