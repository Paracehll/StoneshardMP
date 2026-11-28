if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

with (owner)
{
    other.visible = visible;
    other.x = (0 + bbox_left + ((bbox_right - bbox_left) / 2)) - (other.width / 2);
    other.y = (-10 + bbox_top) - other.height;
    
    if (object_is_ancestor(object_index, o_unit))
    {
        other.x += ((draw_x - x) + textOffset[0]);
        other.y += ((draw_y - y) + textOffset[1]);
    }
}

if (force_visible)
    visible = true;

if (!isStatic)
{
    var _nameplateCollision = collision_rectangle(x - 1, y - 1, x + width + 1, y + height + 1, o_unit_text, false, true);
    
    if (_nameplateCollision)
    {
        var _direction = point_direction(_nameplateCollision.x, _nameplateCollision.y, x, y);
        var _lengthdirX = lengthdir_x(1, _direction);
        var _lengthdirY = lengthdir_y(1, _direction);
        x += _lengthdirX;
        y += _lengthdirY;
        
        repeat (20)
        {
            if (collision_rectangle(x - 1, y - 1, x + width + 1, y + height + 1, _nameplateCollision, false, true))
            {
                x += _lengthdirX;
                y += _lengthdirY;
            }
            else
            {
                break;
            }
        }
        
        x = floor(x);
        y = floor(y);
    }
}
