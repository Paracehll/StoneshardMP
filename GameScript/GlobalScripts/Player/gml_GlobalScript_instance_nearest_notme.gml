function instance_nearest_notme(arg0, arg1, arg2, arg3)
{
    with (arg2)
        x -= 1000000000;
    
    var _exit = 0;
    var n;
    
    do
    {
        n = instance_nearest(arg0, arg1, arg3);
        
        if (n == -4)
            break;
        
        if (!n.hasExit)
        {
            _exit++;
            ds_list_add(global.roadConnectorList, [n, n.x]);
            n.x -= 1000000000;
            
            if (_exit > 100)
            {
                for (var i = 0; i < ds_list_size(global.roadConnectorList); i++)
                {
                    var nt = ds_list_find_value(global.roadConnectorList, i);
                    nt[0].x = nt[1];
                    
                    with (arg2)
                        x += 1000000000;
                    
                    return -4;
                }
            }
        }
    }
    until (n.hasExit);
    
    with (arg2)
        x += 1000000000;
    
    if (n != -4)
    {
        n.hasExit = false;
        return new Vector2(n.x div 52, n.y div 52);
    }
    
    return -4;
}
