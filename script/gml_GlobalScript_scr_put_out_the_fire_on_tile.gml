function scr_put_out_the_fire_on_tile(arg0 = x, arg1 = y)
{
    var _tile = scr_tile_mark_get_instance(arg0 div 26, arg1 div 26);
    
    with (_tile)
    {
        if (object_index == o_p_fire || object_index == o_p_fire_burning_offering)
        {
            duration = 0;
            is_execute = true;
        }
    }
}
