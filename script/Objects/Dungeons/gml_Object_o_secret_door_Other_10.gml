switch (secretType)
{
    case "SecretNorthExit":
        if (is_cave)
        {
            scr_collision_add(o_controller.newgrid, grid_x, grid_y + 1);
            scr_collision_add(o_controller.newgrid, grid_x, grid_y + 2);
            wallgrid_add(grid_x, grid_y + 1, 1);
            wallgrid_add(grid_x, grid_y + 2, 1);
            var obj = instance_create_depth(((grid_x - 1) * 26) + 2, (grid_y + 2) * 26, 0, o_caveWall16);
            obj.depth -= 52;
            obj.culling = 2;
            array_push(objectArray, obj);
            obj = instance_create_depth(((grid_x + 1) * 26) - 2, (grid_y + 2) * 26, 0, o_caveWall15);
            obj.depth -= 52;
            obj.culling = 2;
            array_push(objectArray, obj);
            
            for (var _y = 0; _y < 5; _y++)
            {
                for (var _x = -3; _x < 4; _x++)
                {
                    if (_y == 0)
                    {
                        if (_x > -3 && _x < 3)
                            continue;
                    }
                    
                    if (_y == 1)
                    {
                        if (_x > -2 && _x < 2)
                            continue;
                    }
                    
                    if (_y == 2)
                    {
                        if (_x == 0)
                            continue;
                    }
                    
                    obj = instance_create_depth((grid_x + _x) * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                    obj.depth -= 26;
                    obj.culling = 2;
                    array_push(objectArray, obj);
                }
            }
            
            obj = instance_create_depth(grid_x * 26, ((grid_y + 2) * 26) + 2, 0, o_caveWall08);
            obj.culling = 2;
            array_push(objectArray, obj);
        }
        
        break;
    
    case "SecretSouthExit":
        if (is_cave)
        {
            var obj = instance_create_depth((grid_x + 3) * 26, grid_y * 26, 0, o_caveWall17);
            obj.culling = 2;
            obj = instance_create_depth((grid_x - 2) * 26, (grid_y - 1) * 26, 0, o_caveWall18);
            obj.culling = 2;
            obj = instance_create_depth((grid_x + 2) * 26, (grid_y - 1) * 26, 0, __asset_get_index(secretWall));
            obj.culling = 2;
            obj = instance_create_depth((grid_x - 2) * 26, (grid_y - 1) * 26, 0, __asset_get_index(secretWall));
            obj.culling = 2;
            wallgrid_add(grid_x, grid_y - 1, 1);
            wallgrid_add(grid_x, grid_y - 2, 1);
            wallgrid_remove(grid_x - 1, grid_y, 1);
            wallgrid_remove(grid_x + 1, grid_y, 1);
            obj = instance_create_depth((grid_x - 1) * 26, (grid_y - 2) * 26, 0, o_cave_walldecor03);
            obj.depth -= 78;
            obj.culling = 2;
            array_push(objectArray, obj);
            scr_collision_add(o_controller.newgrid, grid_x, grid_y - 1);
            scr_collision_add(o_controller.newgrid, grid_x + 1, grid_y - 1);
        }
        else
        {
            for (var _x = -1; _x < 2; _x++)
            {
                var obj = instance_create_depth((grid_x + _x) * 26, (grid_y - 2) * 26, 0, __asset_get_index(secretWall));
                obj.alarm[0] = -1;
                obj.image_index = 0;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _x = -1; _x < 2; _x++)
            {
                var obj = instance_create_depth((grid_x + _x) * 26, (grid_y - 1) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 7;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _x = -1; _x < 2; _x++)
            {
                var obj = instance_create_depth((grid_x + _x) * 26, grid_y * 26, 0, __asset_get_index(secretWallBottom));
                obj.image_index = irandom_range(3, 8);
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -1; _y < 1; _y++)
            {
                for (var _x = -1; _x < 2; _x++)
                    scr_collision_add(o_controller.newgrid, grid_x + _x, grid_y + _y);
            }
        }
        
        break;
    
    case "SecretEastExit":
        if (is_cave)
        {
            var obj = instance_create_depth((grid_x + 1) * 26, (grid_y - 2) * 26, 0, o_caveWall20);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            obj = instance_create_depth((grid_x + 2) * 26, (grid_y - 1) * 26, 0, o_caveWall17);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            obj = instance_create_depth((grid_x + 2) * 26, grid_y * 26, 0, o_caveWall04);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            obj = instance_create_depth((grid_x + 1) * 26, (grid_y + 1) * 26, 0, o_caveWall15);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            
            for (var _y = -2; _y < 5; _y++)
            {
                obj = instance_create_depth((grid_x + 2) * 26, (grid_y + _y) * 26, 0, o_caveWall20);
                obj.depth -= 130;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 2; _y++)
                wallgrid_add(grid_x + 2, grid_y + _y, 1);
            
            scr_collision_add(o_controller.newgrid, grid_x + 1, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x + 2, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x + 1, grid_y - 1);
            scr_collision_add(o_controller.newgrid, grid_x + 2, grid_y - 1);
        }
        else
        {
            for (var _y = -2; _y < 1; _y++)
            {
                var obj = instance_create_depth(grid_x * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 6;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 1; _y++)
            {
                var obj = instance_create_depth((grid_x + 1) * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 5;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 1; _y++)
                scr_collision_add(o_controller.newgrid, grid_x, grid_y + _y);
        }
        
        break;
    
    case "SecretWestExit":
        if (is_cave)
        {
            var obj = instance_create_depth((grid_x - 1) * 26, (grid_y - 3) * 26, 0, o_caveWall18);
            obj.depth -= 2600;
            obj.culling = 2;
            array_push(objectArray, obj);
            
            for (var _y = -1; _y < 1; _y++)
            {
                obj = instance_create_depth((grid_x - 1) * 26, (grid_y + _y) * 26, 0, o_caveWall05);
                obj.depth -= 78;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            obj = instance_create_depth((grid_x - 1) * 26, (grid_y + 1) * 26, 0, o_caveWall16);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            
            for (var _y = -3; _y < 3; _y++)
            {
                obj = instance_create_depth((grid_x - 2) * 26, (grid_y + _y) * 26, 0, o_caveWall20);
                obj.depth -= 130;
                obj.culling = 2;
                array_push(objectArray, obj);
                obj = instance_create_depth((grid_x - 3) * 26, (grid_y + _y) * 26, 0, o_caveWall20);
                obj.depth -= 130;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 2; _y++)
                wallgrid_add(grid_x - 2, grid_y + _y, 1);
            
            scr_collision_add(o_controller.newgrid, grid_x - 1, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x - 2, grid_y);
        }
        else
        {
            for (var _y = -2; _y < 1; _y++)
            {
                var obj = instance_create_depth(grid_x * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 5;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 1; _y++)
            {
                var obj = instance_create_depth((grid_x - 1) * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 6;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 1; _y++)
                scr_collision_add(o_controller.newgrid, grid_x, grid_y + _y);
        }
        
        break;
}

switch (secretType)
{
    case "SecretNorthExit":
        if (is_cave)
        {
            scr_collision_add(o_controller.newgrid, grid_x, grid_y + 1);
            scr_collision_add(o_controller.newgrid, grid_x, grid_y + 2);
            wallgrid_add(grid_x, grid_y + 1, 1);
            wallgrid_add(grid_x, grid_y + 2, 1);
            var obj = instance_create_depth(((grid_x - 1) * 26) + 2, (grid_y + 2) * 26, 0, o_caveWall16);
            obj.depth -= 52;
            obj.culling = 2;
            array_push(objectArray, obj);
            obj = instance_create_depth(((grid_x + 1) * 26) - 2, (grid_y + 2) * 26, 0, o_caveWall15);
            obj.depth -= 52;
            obj.culling = 2;
            array_push(objectArray, obj);
            
            for (var _y = 0; _y < 5; _y++)
            {
                for (var _x = -3; _x < 4; _x++)
                {
                    if (_y == 0)
                    {
                        if (_x > -3 && _x < 3)
                            continue;
                    }
                    
                    if (_y == 1)
                    {
                        if (_x > -2 && _x < 2)
                            continue;
                    }
                    
                    if (_y == 2)
                    {
                        if (_x == 0)
                            continue;
                    }
                    
                    obj = instance_create_depth((grid_x + _x) * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                    obj.depth -= 26;
                    obj.culling = 2;
                    array_push(objectArray, obj);
                }
            }
            
            obj = instance_create_depth(grid_x * 26, ((grid_y + 2) * 26) + 2, 0, o_caveWall08);
            obj.culling = 2;
            array_push(objectArray, obj);
        }
        
        break;
    
    case "SecretSouthExit":
        if (is_cave)
        {
            var obj = instance_create_depth((grid_x + 3) * 26, grid_y * 26, 0, o_caveWall17);
            obj.culling = 2;
            obj = instance_create_depth((grid_x - 2) * 26, (grid_y - 1) * 26, 0, o_caveWall18);
            obj.culling = 2;
            obj = instance_create_depth((grid_x + 2) * 26, (grid_y - 1) * 26, 0, __asset_get_index(secretWall));
            obj.culling = 2;
            obj = instance_create_depth((grid_x - 2) * 26, (grid_y - 1) * 26, 0, __asset_get_index(secretWall));
            obj.culling = 2;
            wallgrid_add(grid_x, grid_y - 1, 1);
            wallgrid_add(grid_x, grid_y - 2, 1);
            wallgrid_remove(grid_x - 1, grid_y, 1);
            wallgrid_remove(grid_x + 1, grid_y, 1);
            obj = instance_create_depth((grid_x - 1) * 26, (grid_y - 2) * 26, 0, o_cave_walldecor03);
            obj.depth -= 78;
            obj.culling = 2;
            array_push(objectArray, obj);
            scr_collision_add(o_controller.newgrid, grid_x, grid_y - 1);
            scr_collision_add(o_controller.newgrid, grid_x + 1, grid_y - 1);
        }
        else
        {
            for (var _x = -1; _x < 2; _x++)
            {
                var obj = instance_create_depth((grid_x + _x) * 26, (grid_y - 2) * 26, 0, __asset_get_index(secretWall));
                obj.alarm[0] = -1;
                obj.image_index = 0;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _x = -1; _x < 2; _x++)
            {
                var obj = instance_create_depth((grid_x + _x) * 26, (grid_y - 1) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 7;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _x = -1; _x < 2; _x++)
            {
                var obj = instance_create_depth((grid_x + _x) * 26, grid_y * 26, 0, __asset_get_index(secretWallBottom));
                obj.image_index = irandom_range(3, 8);
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -1; _y < 1; _y++)
            {
                for (var _x = -1; _x < 2; _x++)
                    scr_collision_add(o_controller.newgrid, grid_x + _x, grid_y + _y);
            }
        }
        
        break;
    
    case "SecretEastExit":
        if (is_cave)
        {
            var obj = instance_create_depth((grid_x + 1) * 26, (grid_y - 2) * 26, 0, o_caveWall20);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            obj = instance_create_depth((grid_x + 2) * 26, (grid_y - 1) * 26, 0, o_caveWall17);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            obj = instance_create_depth((grid_x + 2) * 26, grid_y * 26, 0, o_caveWall04);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            obj = instance_create_depth((grid_x + 1) * 26, (grid_y + 1) * 26, 0, o_caveWall15);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            
            for (var _y = -2; _y < 5; _y++)
            {
                obj = instance_create_depth((grid_x + 2) * 26, (grid_y + _y) * 26, 0, o_caveWall20);
                obj.depth -= 130;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 2; _y++)
                wallgrid_add(grid_x + 2, grid_y + _y, 1);
            
            scr_collision_add(o_controller.newgrid, grid_x + 1, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x + 2, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x + 1, grid_y - 1);
            scr_collision_add(o_controller.newgrid, grid_x + 2, grid_y - 1);
        }
        else
        {
            for (var _y = -2; _y < 1; _y++)
            {
                var obj = instance_create_depth(grid_x * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 6;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 1; _y++)
            {
                var obj = instance_create_depth((grid_x + 1) * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 5;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 1; _y++)
                scr_collision_add(o_controller.newgrid, grid_x, grid_y + _y);
        }
        
        break;
    
    case "SecretWestExit":
        if (is_cave)
        {
            var obj = instance_create_depth((grid_x - 1) * 26, (grid_y - 3) * 26, 0, o_caveWall18);
            obj.depth -= 2600;
            obj.culling = 2;
            array_push(objectArray, obj);
            
            for (var _y = -1; _y < 1; _y++)
            {
                obj = instance_create_depth((grid_x - 1) * 26, (grid_y + _y) * 26, 0, o_caveWall05);
                obj.depth -= 78;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            obj = instance_create_depth((grid_x - 1) * 26, (grid_y + 1) * 26, 0, o_caveWall16);
            obj.depth -= 130;
            obj.culling = 2;
            array_push(objectArray, obj);
            
            for (var _y = -3; _y < 3; _y++)
            {
                obj = instance_create_depth((grid_x - 2) * 26, (grid_y + _y) * 26, 0, o_caveWall20);
                obj.depth -= 130;
                obj.culling = 2;
                array_push(objectArray, obj);
                obj = instance_create_depth((grid_x - 3) * 26, (grid_y + _y) * 26, 0, o_caveWall20);
                obj.depth -= 130;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 2; _y++)
                wallgrid_add(grid_x - 2, grid_y + _y, 1);
            
            scr_collision_add(o_controller.newgrid, grid_x - 1, grid_y);
            scr_collision_add(o_controller.newgrid, grid_x - 2, grid_y);
        }
        else
        {
            for (var _y = -2; _y < 1; _y++)
            {
                var obj = instance_create_depth(grid_x * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 5;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 1; _y++)
            {
                var obj = instance_create_depth((grid_x - 1) * 26, (grid_y + _y) * 26, 0, __asset_get_index(secretWall));
                obj.image_index = 6;
                obj.culling = 2;
                array_push(objectArray, obj);
            }
            
            for (var _y = -2; _y < 1; _y++)
                scr_collision_add(o_controller.newgrid, grid_x, grid_y + _y);
        }
        
        break;
}
