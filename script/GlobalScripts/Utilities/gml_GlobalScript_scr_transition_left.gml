function scr_transition_left()
{
    var _shift = 1;
    
    for (var i = _shift; i < ((room_height / 26) - _shift); i++)
    {
        if (!scr_pat_prototype(0, 0 + (26 * i), 0, 0))
        {
            with (instance_create_depth(13, 0 + (26 * i) + 13, 0, o_tile_transition))
            {
                image_angle = 90;
                dX = -1;
                dY = 0;
            }
        }
        
        instance_create_depth(0, 26 * i, 0, o_locationBorder);
        instance_create_depth(26, 26 * i, 0, o_animal_border_destroyer);
    }
}
