var _nameplateCollision = collision_rectangle(x - 1, y - 1, x + width + 1, y + height + 1, o_nameplate, false, true);

if (_nameplateCollision)
{
    var _direction = point_direction(_nameplateCollision.x, _nameplateCollision.y, x, y);
    var _lengthdirX = lengthdir_x(1, _direction);
    var _lengthdirY = lengthdir_y(1, _direction);
    x += _lengthdirX;
    y += _lengthdirY;
    
    repeat (10)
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

hover = position_meeting(mouse_x, mouse_y, id) && !global.skill_activate && !position_meeting(global.guiMouseX, global.guiMouseY, c_GUI) && !scr_is_cutscene();
