if (scr_chance_value(2))
{
    repeat (irandom_range(2, 3))
    {
        var _x = x + choose(-26, 0, 26);
        var _y = y + choose(-26, 0, 26);
        
        if (position_meeting(_x, _y, o_water_grid))
        {
            if (!position_meeting(_x + 13, _y + 13, o_enemy) && !scr_pat_prototype(_x, _y))
                instance_create_depth(_x, _y, 0, choose(o_duck01, o_duck02));
        }
    }
}
