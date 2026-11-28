if (!isActive)
    exit;

if (!playerExists && instance_exists(o_player))
{
    alarm[0] = 200;
    exit;
}

with (o_player)
{
    var _cellX = x div 26;
    var _cellY = y div 26;
    
    for (var _x = -2; _x <= 2; _x++)
    {
        for (var _y = -2; _y <= 2; _y++)
        {
            if (_x == 0 && _y == 0)
                continue;
            
            with (o_controller)
            {
                scr_collision_add(newgrid, _cellX + _x, _cellY + _y);
                wallgrid_add(_cellX + _x, _cellY + _y, 1);
            }
        }
    }
    
    if (!scr_is_rest(5376))
    {
        with (o_Meditative_Attitude)
            event_user(2);
    }
}

if (turnPrevious != o_controller.turns)
{
    if (turns == 0)
    {
        scr_console_save(["sleep"]);
        scr_console_load([""]);
    }
    
    turns--;
    turnPrevious = o_controller.turns;
}
