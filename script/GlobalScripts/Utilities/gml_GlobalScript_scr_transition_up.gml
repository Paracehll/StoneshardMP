function scr_transition_up()
{
    var _shift = 1;
    
    for (var i = _shift; i < ((room_width / 26) - _shift); i++)
    {
        if (!scr_pat_prototype(0 + (26 * i), 0, 0, 0))
        {
            with (instance_create_depth(0 + (26 * i) + 13, 13, 0, o_tile_transition))
            {
                image_angle = 0;
                dX = 0;
                dY = -1;
            }
        }
        
        var _x = 26 * i;
        var _y = 0;
        
        if (!place_meeting(_x, _y, o_locationBorder))
        {
            with (instance_create_depth(26 * i, 0, 0, o_locationBorder))
                image_index = 2;
        }
        
        instance_create_depth(26 * i, 26, 0, o_animal_border_destroyer);
    }
}
