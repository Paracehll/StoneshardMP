function scr_checkUnitFogVisible(arg0 = id)
{
    if (!instance_exists(o_fogrender) || !global.fog)
        return true;
    
    if (instance_exists(o_fogrender))
    {
        if (object_is_ancestor(object_index, o_unit))
        {
            var _length = array_length(placelist);
            
            for (var i = 0; i < _length; i += 2)
            {
                if (ds_grid_get(o_fogrender.fogmap, grid_x + placelist[i], grid_y + placelist[i + 1]))
                    return true;
            }
        }
        else
        {
            return ds_grid_get(o_fogrender.fogmap, grid_x, grid_y);
        }
    }
    
    return false;
}
