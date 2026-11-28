var i = 0;

with (all)
{
    if (object_is_ancestor(object_index, o_barrier))
    {
        ds_grid_set(other.map, i, 0, object_index);
        ds_grid_set(other.map, i, 1, x - other.x);
        ds_grid_set(other.map, i, 2, y - other.y);
        i++;
    }
}

ds_map_add(global.presset_map, room_get_name(room), map);
