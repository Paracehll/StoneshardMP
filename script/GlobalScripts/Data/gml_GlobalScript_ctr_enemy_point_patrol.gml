function ctr_enemy_point_patrol(arg0) constructor
{
    static patrol = function(arg0, arg1, arg2)
    {
        x = owner.x;
        y = owner.y;
        
        if (scr_tile_distance_xy(x, y, arg0, arg1) > arg2)
        {
            with (owner)
                scr_enemy_priority_path_target(arg0, arg1);
        }
        else
        {
            time = max(0, time - 1);
            
            if (to_x == -4 || scr_tile_distance_xy(x, y, to_x, to_y) <= 2 || time == 0)
            {
                to_x = arg0 + (random(arg2) * 26 * choose(-1, 1));
                to_y = arg1 + (random(arg2) * 26 * choose(-1, 1));
                to_x = ((to_x div 26) * 26) + 13;
                to_y = ((to_y div 26) * 26) + 13;
                time = irandom_range(time_min, time_max);
            }
            
            var _x2 = to_x;
            var _y2 = to_y;
            
            with (owner)
                scr_enemy_priority_path_target(_x2, _y2, true);
        }
    };
    
    to_x = -4;
    to_y = -4;
    time_min = 5;
    time_max = 10;
    time = 0;
    owner = arg0;
    x = 0;
    y = 0;
}
