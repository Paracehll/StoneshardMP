function scr_stonemod_item_sprite_like(arg0, arg1)
{
    if (is_undefined(arg1) || arg1 == -4 || !sprite_exists(arg1))
        exit;
    
    sprite_set_offset(arg0, sprite_get_xoffset(arg1), sprite_get_yoffset(arg1));
    var _anchor = ds_map_find_value(global.customizationAnchors, arg1);
    
    if (!is_undefined(_anchor))
        ds_map_set(global.customizationAnchors, arg0, _anchor);
}
