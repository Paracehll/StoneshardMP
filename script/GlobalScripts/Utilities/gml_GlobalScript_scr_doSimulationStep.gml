function scr_doSimulationStep(arg0, arg1, arg2)
{
    var oldMap = arg0;
    var deathLimit = arg1;
    var birthLimit = arg2;
    var newMap;
    
    for (var i = 0; i < array_height_2d(oldMap); i++)
    {
        for (var j = 0; j < array_length_2d(oldMap, i); j++)
        {
            var nbs = scr_countAliveNeighbours(oldMap, i, j);
            
            if (oldMap[i][j])
            {
                if (nbs < deathLimit)
                    newMap[i][j] = false;
                else
                    newMap[i][j] = true;
            }
            else if (!oldMap[i][j])
            {
                if (nbs > birthLimit)
                    newMap[i][j] = true;
                else
                    newMap[i][j] = false;
            }
        }
    }
    
    return newMap;
}
