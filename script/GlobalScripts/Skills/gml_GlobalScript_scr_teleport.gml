function scr_teleport(arg0, arg1)
{
    var R = arg0;
    var sector = arg1;
    var start_x = grid_x - R;
    var end_x = grid_x;
    var start_y = grid_y - R;
    var end_y = grid_y;
    
    if (room == r_p_CorruptedChurch)
    {
        R = 1;
        sector = choose(1, 2, 3);
    }
    
    if (sector == 1 || sector == 3)
    {
        start_x = grid_x;
        end_x = grid_x + R;
    }
    
    if (sector == 2 || sector == 3)
    {
        start_y = grid_y;
        end_y = grid_y + R;
    }
    
    var coordinates = -4;
    var n = 0;
    
    for (var i = start_x; i <= end_x; i++)
    {
        for (var j = start_y; j <= end_y; j++)
        {
            if (!scr_pat_prototype(i * 26, j * 26, 0, 0))
            {
                coordinates[n][0] = i;
                coordinates[n][1] = j;
                n++;
            }
        }
    }
    
    var size = array_height_2d(coordinates) - 2;
    
    if (size <= 0)
    {
        if (sector == 3)
            sector = choose(0, 1, 2);
        else if (sector == 2)
            sector = choose(0, 1, 3);
        else if (sector == 1)
            sector = choose(0, 2, 3);
        else
            sector = choose(1, 2, 3);
        
        scr_teleport(R, sector);
        return 0;
    }
    
    var k = irandom(size);
    var _x = coordinates[k][0];
    var _y = coordinates[k][1];
    
    if (grid_x == _x && grid_y == _y)
    {
        _x += coordinates[k + 1][0];
        _y += coordinates[k + 1][1];
    }
    
    with (instance_create_depth(_x * 26, _y * 26, 0, o_teleport))
        owner = other.id;
}
