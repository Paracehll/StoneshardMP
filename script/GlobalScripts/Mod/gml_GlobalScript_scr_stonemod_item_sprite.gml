function scr_stonemod_item_sprite(arg0, arg1, arg2)
{
    scr_stonemod_item_sprite_like(arg2, ds_map_find_value(arg0, arg1));
    ds_map_set(arg0, arg1, arg2);
}
