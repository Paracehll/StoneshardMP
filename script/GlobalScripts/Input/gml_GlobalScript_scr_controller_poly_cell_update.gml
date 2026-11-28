function scr_controller_poly_cell_update()
{
    with (o_enemy)
    {
        if (is_poly_cell)
        {
            if (!ds_map_exists(global.poly_cell_map, id))
            {
                ds_map_set(global.poly_cell_map, id, true);
                array_push(global.poly_cell_array, id);
            }
        }
    }
    
    var _count = array_length(global.poly_cell_array);
    var i = _count - 1;
    
    while (i >= 0)
    {
        if (!instance_exists(global.poly_cell_array[i]))
            array_delete(global.poly_cell_array, i, 1);
        
        i--;
    }
    
    global.poly_cell_exists = array_length(global.poly_cell_array) > 0;
}
