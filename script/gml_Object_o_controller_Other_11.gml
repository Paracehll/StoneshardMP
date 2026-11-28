var _posgrid = posgrid;
var _newgrid = newgrid;
ds_grid_clear(posgrid, -4);

with (o_interactive_stuff)
{
    if (is_broke && !can_broke)
        continue;
    
    var _placelist_array_length = array_length(placelist);
    grid_x = (x + placelist_offset[0]) div 26;
    grid_y = (y + placelist_offset[1]) div 26;
    
    for (var i = 0; i < _placelist_array_length; i += 2)
        ds_grid_set(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
}

with (o_campfire_crafted)
{
    var _placelist_array_length = array_length(placelist);
    grid_x = (x + placelist_offset[0]) div 26;
    grid_y = (y + placelist_offset[1]) div 26;
    
    for (var i = 0; i < _placelist_array_length; i += 2)
        ds_grid_set(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
}

with (c_container)
{
    var _placelist_array_length = array_length(placelist);
    grid_x = (x + placelist_offset[0]) div 26;
    grid_y = (y + placelist_offset[1]) div 26;
    
    for (var i = 0; i < _placelist_array_length; i += 2)
        ds_grid_set(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
}

with (c_broken)
{
    var _placelist_array_length = array_length(placelist);
    grid_x = (x + placelist_offset[0]) div 26;
    grid_y = (y + placelist_offset[1]) div 26;
    
    for (var i = 0; i < _placelist_array_length; i += 2)
        ds_grid_set(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
}

with (o_stone_spikes_instance)
{
    var _placelist_array_length = array_length(placelist);
    grid_x = (x + placelist_offset[0]) div 26;
    grid_y = (y + placelist_offset[1]) div 26;
    
    for (var i = 0; i < _placelist_array_length; i += 2)
        ds_grid_set(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
}

with (o_transitions_door)
{
    var _placelist_array_length = array_length(placelist);
    grid_x = x div 26;
    grid_y = y div 26;
    
    for (var i = 0; i < _placelist_array_length; i += 2)
        ds_grid_set(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
}

with (o_sight)
{
    var _placelist_array_length = array_length(placelist);
    
    for (var i = 0; i < _placelist_array_length; i += 2)
        ds_grid_set(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
}

var _posgrid_width = ds_grid_width(_posgrid);
var _posgrid_height = ds_grid_height(_posgrid);

with (o_unit)
{
    if (object_is_ancestor(object_index, o_bird_parent))
    {
        if (is_flying)
            continue;
    }
    
    grid_x = xx div 26;
    grid_y = yy div 26;
    
    if (grid_x >= 0 && grid_y >= 0 && grid_x < _posgrid_width && grid_y < _posgrid_height)
    {
        if (state != "KO")
        {
            var _placelist_count = array_length(placelist);
            
            for (var i = 0; i < _placelist_count; i += 2)
                ds_grid_set_ext(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
            
            if (!object_is(object_index, 3480))
                scr_collision_add_enemy(_newgrid, grid_x, grid_y);
            
            ds_grid_set(_posgrid, grid_x, grid_y, id);
        }
    }
}

with (c_stuff_breaking_multitile_units)
{
    var _placelist_array_length = array_length(placelist);
    grid_x = (x + placelist_offset[0]) div 26;
    grid_y = (y + placelist_offset[1]) div 26;
    
    for (var i = 0; i < _placelist_array_length; i += 2)
    {
        scr_collision_add(_newgrid, grid_x + placelist[i], grid_y + placelist[i + 1]);
        var _cell = ds_grid_get(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1]);
        
        if (instance_exists(_cell) && _cell.object_index == o_ancientTroll)
        {
            HP = 0;
            is_poly_cell_fix = true;
            poly_cell_instance = _cell.id;
        }
    }
}

with (o_runic_boulder)
{
    var _boulder = id;
    var _placelist_array_length = array_length(placelist);
    grid_x = (x + placelist_offset[0]) div 26;
    grid_y = (y + placelist_offset[1]) div 26;
    
    for (var i = 0; i < _placelist_array_length; i += 2)
    {
        scr_collision_add_enemy(_newgrid, grid_x + placelist[i], grid_y + placelist[i + 1]);
        
        with (ds_grid_get(_posgrid, grid_x + placelist[i], grid_y + placelist[i + 1]))
        {
            if (object_is(object_index, 3804))
            {
                if (is_unit_runic_boulder_crash)
                    _boulder.HP = 0;
            }
        }
    }
}
