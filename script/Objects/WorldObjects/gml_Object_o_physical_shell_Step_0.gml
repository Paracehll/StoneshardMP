event_inherited();
diss /= 1.4;
distance = point_distance(x, y, target_x, target_y);
relative_distance = (total_distance - distance) / total_distance;
yy = (-power(relative_distance, 2) + relative_distance) * 4;
