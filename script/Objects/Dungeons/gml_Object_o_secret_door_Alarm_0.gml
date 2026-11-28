switch (image_index)
{
    case 0:
        secretType = "SecretNorthExit";
        isVertical = true;
        break;
    
    case 1:
        secretType = "SecretSouthExit";
        isVertical = true;
        
        if (!is_cave)
        {
            scr_collision_add(o_controller.newgrid, grid_x, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x, grid_y - 1);
            array_push(secretObject, instance_nearest(x, y, o_secretcorridor02));
        }
        
        break;
    
    case 2:
        secretType = "SecretEastExit";
        
        if (is_cave)
        {
            scr_collision_add(o_controller.newgrid, grid_x, grid_y + 1);
            scr_collision_add(o_controller.newgrid, grid_x + 1, grid_y + 1);
        }
        else
        {
            scr_collision_add(o_controller.newgrid, grid_x, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x + 1, grid_y);
            array_push(secretObject, instance_nearest(x, y, o_wall_secret));
            array_push(secretObject, instance_nearest(x, y, o_secretcorridor01));
        }
        
        break;
    
    case 3:
        secretType = "SecretWestExit";
        
        if (is_cave)
        {
            scr_collision_add(o_controller.newgrid, grid_x, grid_y + 1);
        }
        else
        {
            scr_collision_add(o_controller.newgrid, grid_x, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x - 1, grid_y);
            array_push(secretObject, instance_nearest(x, y, o_wall_secret));
            array_push(secretObject, instance_nearest(x, y, o_secretcorridor01));
        }
        
        break;
}

var size = array_length(secretObject);

if (size > 0)
{
    for (var i = 0; i < size; i++)
    {
        var obj = secretObject[i];
        
        if (obj != -4)
            obj.visible = false;
    }
}

event_user(0);
