event_inherited();

if (instance_exists(target))
{
    visible = true;
    diss /= 1.4;
    
    if (type == "spear")
        angle = direction + (-40 * relative_distance * side) + 180;
    else
        angle = point_distance(x, y, target_x, target_y) * 3;
    
    distance = point_distance(x, y, target_x, target_y);
    relative_distance = (total_distance - distance) / total_distance;
    yy = (-power(relative_distance, 2) + relative_distance) * 4;
    draw_y = y - (20 * yy);
}

if (instance_exists(loot_object))
    event_perform_object(loot_object.object_index, ev_other, ev_user10);
