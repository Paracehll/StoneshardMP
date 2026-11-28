function scr_enemyTransitTriggersCreate()
{
    with (o_enemyTransitSpawnTrigger)
        instance_destroy();
    
    var _playerX = o_player.x div 26;
    var _playerY = o_player.y div 26;
    
    if (global.enemyChasePattern == "horizontal")
    {
        var _isFreeCollisionTile = astar_get_cell(o_controller.newgrid, _playerX - 1, _playerY) == 0 && astar_get_cell(o_controller.newgrid, _playerX + 1, _playerY) == 0;
        
        if (_isFreeCollisionTile)
        {
            for (var _x = -1; _x <= 1; _x++)
            {
                with (o_player)
                    instance_create_depth(((x div 26) * 26) + (_x * 26) + 13, ((y div 26) * 26) + 13, 0, o_enemyTransitSpawnTrigger);
            }
        }
        else
        {
            for (var _y = -1; _y <= 1; _y++)
            {
                for (var _x = -1; _x <= 1; _x++)
                {
                    if ((_x == 0 && _y == -1) || (_x == 0 && _y == 1))
                        continue;
                    
                    if ((_x == 0 && _y == 0) || astar_get_cell(o_controller.newgrid, _playerX + _x, _playerY + _y) == -1)
                        continue;
                    
                    with (o_player)
                        instance_create_depth(((x div 26) * 26) + (_x * 26) + 13, ((y div 26) * 26) + (_y * 26) + 13, 0, o_enemyTransitSpawnTrigger);
                }
            }
        }
    }
    else
    {
        var _isFreeCollisionTile = astar_get_cell(o_controller.newgrid, _playerX, _playerY - 1) == 0 && astar_get_cell(o_controller.newgrid, _playerX, _playerY + 1) == 0;
        
        if (_isFreeCollisionTile)
        {
            for (var _y = -1; _y <= 1; _y++)
            {
                with (o_player)
                    instance_create_depth(((x div 26) * 26) + 13, ((y div 26) * 26) + (_y * 26) + 13, 0, o_enemyTransitSpawnTrigger);
            }
        }
        else
        {
            for (var _y = -1; _y <= 1; _y++)
            {
                for (var _x = -1; _x <= 1; _x++)
                {
                    if ((_x == -1 && _y == 0) || (_x == 1 && _y == 0))
                        continue;
                    
                    if ((_x == 0 && _y == 0) || astar_get_cell(o_controller.newgrid, _playerX + _x, _playerY + _y) == -1)
                        continue;
                    
                    with (o_player)
                        instance_create_depth(((x div 26) * 26) + (_x * 26) + 13, ((y div 26) * 26) + (_y * 26) + 13, 0, o_enemyTransitSpawnTrigger);
                }
            }
        }
    }
    
    global.enemyChasePattern = "horizontal";
}
