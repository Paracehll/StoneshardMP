is_open = true;
is_execute = true;

if (instance_exists(o_player))
{
    scr_random_speech("secretRoom", 100);
    scr_actionsLog("secretRoom", [scr_actionsLogGetName(5376)]);
    achivmentTombRaider("TombRaiderSecret");
}

switch (secretType)
{
    case "SecretNorthExit":
        scr_collision_clear(o_controller.newgrid, grid_x, grid_y + 1);
        scr_collision_clear(o_controller.newgrid, grid_x, grid_y + 2);
        wallgrid_remove(grid_x, grid_y + 1, 1);
        wallgrid_remove(grid_x, grid_y + 2, 1);
        break;
    
    case "SecretSouthExit":
        scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
        scr_collision_clear(o_controller.newgrid, grid_x, grid_y - 1);
        scr_collision_clear(o_controller.newgrid, grid_x, grid_y - 2);
        wallgrid_remove(grid_x, grid_y, 1);
        wallgrid_remove(grid_x, grid_y - 1, 1);
        wallgrid_remove(grid_x, grid_y - 2, 1);
        break;
    
    case "SecretEastExit":
        if (is_cave)
        {
            scr_collision_clear(o_controller.newgrid, grid_x + 1, grid_y);
            scr_collision_clear(o_controller.newgrid, grid_x + 2, grid_y);
            scr_collision_clear(o_controller.newgrid, grid_x + 2, grid_y - 1);
            wallgrid_remove(grid_x + 1, grid_y, 1);
            wallgrid_remove(grid_x + 2, grid_y, 1);
            wallgrid_remove(grid_x + 2, grid_y - 1, 1);
        }
        else
        {
            scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
            scr_collision_clear(o_controller.newgrid, grid_x + 1, grid_y);
            wallgrid_remove(grid_x, grid_y, 1);
            wallgrid_remove(grid_x + 1, grid_y, 1);
        }
        
        break;
    
    case "SecretWestExit":
        if (is_cave)
        {
            scr_collision_clear(o_controller.newgrid, grid_x - 1, grid_y);
            scr_collision_clear(o_controller.newgrid, grid_x - 2, grid_y);
            wallgrid_remove(grid_x - 1, grid_y, 1);
            wallgrid_remove(grid_x - 2, grid_y, 1);
        }
        else
        {
            scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
            scr_collision_clear(o_controller.newgrid, grid_x - 1, grid_y);
            wallgrid_remove(grid_x, grid_y, 1);
            wallgrid_remove(grid_x - 1, grid_y, 1);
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
            obj.visible = true;
    }
}

size = array_length(objectArray);

for (var i = 0; i < size; i++)
{
    with (objectArray[i])
        instance_destroy();
}

alarm[1] = 2;
