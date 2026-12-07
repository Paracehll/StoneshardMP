event_inherited();

if (is_full_destroy)
{
    with (corpse)
    {
        image_index = 1;
        i_index = 1;
        ds_map_replace(data, "i_index", i_index);
    }
}
