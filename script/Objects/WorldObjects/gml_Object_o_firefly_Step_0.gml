if (ds_map_find_value(global.timeDataMap, "hours") >= 4 && ds_map_find_value(global.timeDataMap, "hours") <= 23)
{
    maxAlpha = 0;
}
else
{
    var _unitNearest = instance_nearest(x, y, o_unit);
    var _unitNear = false;
    
    if (_unitNearest && _unitNearest.visible)
        _unitNear = point_distance(x, y, _unitNearest.x, _unitNearest.y) <= minDistance;
    
    if (_unitNear)
    {
        alarm[0] = -1;
        maxAlpha = 0;
    }
    else
    {
        if (maxAlpha == 0)
            alarm[0] = irandom_range(room_speed * 5, room_speed * 10);
        
        maxAlpha = 1;
    }
}

visible = image_alpha > 0;

if (!alarm[0])
    image_alpha = scr_approach(image_alpha, maxAlpha, 0.05);
