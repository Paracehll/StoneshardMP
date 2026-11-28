var map = ds_map_find_value(global.presset_map, "r_test1");

for (var i = 0; i < ds_grid_width(map); i++)
{
    for (var j = 0; j < ds_grid_height(map); j++)
    {
        if (ds_grid_get(map, i, 0))
            instance_create_depth(x + ds_grid_get(map, i, 1), y + ds_grid_get(map, i, 2), 0, ds_grid_get(map, i, 0));
    }
}

instance_destroy();
