function aStar(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    var movecost = 1;
    var tiebreaker = 0.001;
    var OPEN = ds_priority_create();
    var COST = __dsDebuggerMapCreate();
    var PARENT = __dsDebuggerMapCreate();
    var start = int64((arg0 << 26) | arg1);
    var goal = int64((arg2 << 26) | arg3);
    
    if (start == goal)
        return false;
    
    if (ds_list_find_index(arg7, start) || ds_list_find_index(arg7, goal))
        return false;
    
    ds_map_set(COST, start, 0);
    var waypoint = -1;
    ds_priority_add(OPEN, start, ds_map_find_value(COST, start));
    var loops = 0;
    var maxloops = 100000;
    
    while (!ds_priority_empty(OPEN) && loops < maxloops)
    {
        loops++;
        var cur = ds_priority_delete_min(OPEN);
        
        if (cur == goal)
        {
            waypoint = goal;
            ds_priority_destroy(OPEN);
            COST = __dsDebuggerMapDestroy(COST);
            break;
        }
        
        var cx = int64(cur >> 26);
        var cy = int64(cur & 65535);
        
        for (var i = 0; i < 4; i++)
        {
            var nx = cx;
            var ny = cy;
            var go = true;
            
            switch (i)
            {
                case 0:
                    if (nx < arg4)
                        nx++;
                    else
                        go = !go;
                    
                    break;
                
                case 1:
                    if (ny > 0)
                        ny--;
                    else
                        go = !go;
                    
                    break;
                
                case 2:
                    if (nx > 0)
                        nx--;
                    else
                        go = !go;
                    
                    break;
                
                case 3:
                    if (ny < arg5)
                        ny++;
                    else
                        go = !go;
                    
                    break;
            }
            
            if (!go)
                break;
            
            var neighbor = int64((nx << 26) | ny);
            
            if (!ds_list_find_index(arg7, neighbor))
            {
                var price = ds_map_find_value(COST, cur) + movecost;
                
                if (!ds_map_exists(COST, neighbor) || price < ds_map_find_value(COST, neighbor))
                {
                    var hx = abs((arg2 * arg6) - (nx * arg6));
                    var hy = abs((arg3 * arg6) - (ny * arg6));
                    var t1 = nx - arg2;
                    t1 = ny - arg3;
                    var t2 = arg0 - arg2;
                    t2 = arg1 - arg3;
                    var trend = abs((t1 * t2) - (t2 * t1)) * tiebreaker;
                    var heuristic = hx + hy + trend;
                    var priority = price + heuristic;
                    ds_priority_add(OPEN, neighbor, priority);
                    ds_map_set(COST, neighbor, price);
                    ds_map_set(PARENT, neighbor, cur);
                }
            }
        }
    }
    
    if (loops >= maxloops)
        return false;
    
    if (!waypoint)
        return false;
    
    var path = __dsDebuggerListCreate();
    
    while (waypoint != start)
    {
        ds_list_insert(path, 0, waypoint);
        var wx = int64(waypoint >> 26);
        var wy = int64(waypoint & 65535);
        waypoint = ds_map_find_value(PARENT, waypoint);
        
        if (waypoint == start)
        {
            ds_list_insert(path, 0, waypoint);
            break;
        }
    }
    
    PARENT = __dsDebuggerMapDestroy(PARENT);
    return path;
}
