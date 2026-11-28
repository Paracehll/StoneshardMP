function scr_mouse_on_unit()
{
    var _mouse_instance = scr_cursor_get_pointed_instance();
    
    with (_mouse_instance)
    {
        if (object_is(object_index, 3804))
            return id;
    }
    
    with (o_controller)
    {
        with (ds_grid_get_ext(posgrid, mouse_x div 26, mouse_y div 26))
        {
            if (object_is(object_index, 3804))
            {
                if (is_poly_cell)
                    return id;
            }
        }
    }
    
    return -4;
}
