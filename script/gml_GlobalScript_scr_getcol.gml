function scr_getcol()
{
    var col = ds_grid_get_ext(o_controller.posgrid, argument[0] / 26, argument[1] / 26);
    
    if (col)
    {
        if (instance_exists(col))
        {
            if (object_is_ancestor(col.object_index, argument[2]))
                return col;
        }
    }
    
    return false;
}
