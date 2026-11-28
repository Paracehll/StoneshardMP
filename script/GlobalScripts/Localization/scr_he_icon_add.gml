function scr_he_icon_add(arg0, arg1, arg2, arg3)
{
    var _hud = asset_get_index("s_heh_" + string_delete(arg1, 1, 2));
    ds_map_set(global.he_icon, arg0, sprite_exists(_hud) ? _hud : asset_get_index(arg1));
    ds_map_set(global.he_small, arg0, asset_get_index(arg2));
    ds_map_set(global.he_skill, arg0, (arg3 == "") ? -1 : asset_get_index(arg3));
}
