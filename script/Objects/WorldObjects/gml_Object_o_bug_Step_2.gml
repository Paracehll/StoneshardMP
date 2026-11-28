dir = lerp(dir, lastDirection, 0.1);
spd = lerp(spd, lastSpeed, 0.1);
var _roundedDir = round(dir);

if (_roundedDir == lastDirection)
{
    lastDirection = irandom_range(_roundedDir - 60, _roundedDir + 60);
    lastSpeed = irandom_range(minSpeed, maxSpeed);
}

image_angle = _roundedDir;
x += lengthdir_x(spd, _roundedDir);
y += lengthdir_y(spd, _roundedDir);

if (!alarm[0])
{
    var _wallCollision = instance_place(x, y, o_wall_parent);
    
    if (_wallCollision)
    {
        if (bbox_left >= _wallCollision.bbox_left && bbox_right <= _wallCollision.bbox_right && bbox_top >= _wallCollision.bbox_top && bbox_bottom <= _wallCollision.bbox_bottom)
            instance_destroy();
    }
}
