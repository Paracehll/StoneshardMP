event_inherited();

if (speed > 0)
{
    speed /= division_coef;
    depth = (-speed - y) + 20;
    image_angle += (speed * speed);
}

if (speed < 3 && scr_chance_value(10, 1))
{
    if (!scr_is_ground(x, y))
    {
        instance_create_depth(x, y, 0, o_water_bilp);
        instance_destroy();
    }
}

var _barrierCollision = scr_pat_prototype(x + (vspeed * 2), y + (hspeed * 2)) || place_meeting(x, y, o_barrier);
var _hitMassCollision = instance_place(x, y, o_hit_mass);
var _posId = ds_grid_get_ext(o_controller.posgrid, x div 26, y div 26);
var _unitCollision = instance_is(_posId, 3804) ? _posId : -4;

if (_barrierCollision && !_unitCollision)
{
    if (speed > 0)
    {
        if (scr_chance_value(1))
            unitCollisionEnabled = false;
        
        var _coords = findFreeTile(x, y);
        speed /= 1.1;
        direction = point_direction(x, y, _coords.x + 13, _coords.y + 13);
        x = xprevious;
        y = yprevious;
    }
}
else if (unitCollisionEnabled)
{
    if (!alarm[0])
    {
        if (_unitCollision && _unitCollision.visible)
        {
            direction = point_direction(_unitCollision.x, _unitCollision.y, x, y);
            speed = lite * 2;
            image_angle += lite;
        }
    }
}

if (_hitMassCollision && !alarm[0])
{
    speed = 6;
    direction = point_direction(_hitMassCollision.x, _hitMassCollision.y, x, y);
}

if (speed == 0 && instance_place(x, y, o_wall_parent))
{
    if (scr_pat_prototype(x, y))
        instance_destroy();
}
