function scr_transition_right()
{
    var _shift = 1;
    
    for (var i = _shift; i < ((room_height / 26) - _shift); i++)
    {
        if (!scr_pat_prototype(room_width - 26, 0 + (26 * i), 0, 0))
        {
            with (instance_create_depth((room_width - 26) + 13, 0 + (26 * i) + 13, 0, o_tile_transition))
            {
                image_angle = -90;
                dX = 1;
                dY = 0;
            }
        }
        
        var _x = room_width - 26;
        var _y = 26 * i;
        
        if (!place_meeting(_x, _y, o_locationBorder))
        {
            with (instance_create_depth(room_width - 26, 26 * i, 0, o_locationBorder))
                image_index = 4;
        }
        
        instance_create_depth(room_width - 52, 26 * i, 0, o_animal_border_destroyer);
    }
}
