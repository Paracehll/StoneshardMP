if (instance_exists(o_forestGenerationController) || instance_exists(o_fieldGenerationController))
{
    if (scr_chance_value(5))
    {
        repeat (30)
        {
            var _x = x + (choose(-2, 0, 2) * 26) + 13;
            var _y = y + (choose(-2, 0, 2) * 26) + 13;
            
            if (_x < room_width && _x > 0 && _y > 0 && _y < room_height)
            {
                if (!(position_meeting(_x, _y, o_water_grid) || position_meeting(_x, _y, o_bridge_marker)))
                {
                    instance_create_depth(_x, _y, 0, choose(o_willow_01, o_willow_02, o_willow_03));
                    break;
                }
            }
        }
    }
}
