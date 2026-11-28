function scr_countAliveNeighbours(arg0, arg1, arg2)
{
    var map = arg0;
    var xx = arg1;
    var yy = arg2;
    var count = 0;
    
    for (var i = -1; i < 2; i++)
    {
        for (var j = -1; j < 2; j++)
        {
            var neighbour_x = xx + i;
            var neighbour_y = yy + j;
            
            if (i == 0 && j == 0)
                continue;
            else if (neighbour_x < 0 || neighbour_y < 0 || neighbour_x >= array_height_2d(map) || neighbour_y >= array_length_2d(map, 0))
                count++;
            else if (map[neighbour_x][neighbour_y])
                count++;
        }
    }
    
    return count;
}
