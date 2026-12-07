var _target = target;
var _target_exists = instance_exists(_target);

if (instance_exists(owner))
{
    with (instance_create_depth(owner.x, owner.y, 0, o_troll_rock))
    {
        target = instance_create_depth(other.point_x, other.point_y, 0, o_attacked_target);
        
        if (_target_exists)
        {
            with (target)
            {
                if ((_target.x div 26) == (x div 26) && (_target.y div 26) == (y div 26))
                    ds_grid_set(o_controller.posgrid, x div 26, y div 26, _target);
            }
        }
        
        direction = point_direction(x, y, target.x, target.y);
        name = other.name;
        owner = other.owner;
        depth = -y - 26;
        speed = 10;
    }
    
    if (_target_exists)
    {
        with (owner)
            scr_setside(other.target);
    }
}
