function scr_colorTextColorsMap(arg0)
{
    if (arg0)
    {
        global.colorTextMap = __dsDebuggerMapCreate();
        ds_map_add(global.colorTextMap, "~w~", 16777215);
        ds_map_add(global.colorTextMap, "~r~", make_colour_rgb(158, 27, 49));
        ds_map_add(global.colorTextMap, "~dr~", make_colour_rgb(191, 0, 0));
        ds_map_add(global.colorTextMap, "~lr~", make_colour_rgb(197, 92, 92));
        ds_map_add(global.colorTextMap, "~ur~", make_color_rgb(236, 77, 73));
        ds_map_add(global.colorTextMap, "~lsr~", make_colour_rgb(172, 60, 81));
        ds_map_add(global.colorTextMap, "~pr~", make_color_rgb(167, 125, 135));
        ds_map_add(global.colorTextMap, "~lg~", make_colour_rgb(114, 222, 142));
        ds_map_add(global.colorTextMap, "~g~", make_colour_rgb(14, 215, 142));
        ds_map_add(global.colorTextMap, "~cg~", make_colour_rgb(94, 239, 37));
        ds_map_add(global.colorTextMap, "~gr~", make_colour_rgb(157, 154, 154));
        ds_map_add(global.colorTextMap, "~grm~", make_colour_rgb(113, 114, 94));
        ds_map_add(global.colorTextMap, "~grs~", make_colour_rgb(80, 80, 87));
        ds_map_add(global.colorTextMap, "~grd~", make_color_rgb(74, 72, 86));
        ds_map_add(global.colorTextMap, "~mpb~", make_colour_rgb(23, 98, 171));
        ds_map_add(global.colorTextMap, "~bl~", make_colour_rgb(39, 177, 234));
        ds_map_add(global.colorTextMap, "~y~", make_color_rgb(246, 187, 21));
        ds_map_add(global.colorTextMap, "~сy~", make_color_rgb(254, 228, 108));
        ds_map_add(global.colorTextMap, "~ly~", make_color_rgb(255, 246, 181));
        ds_map_add(global.colorTextMap, "~sy~", make_color_rgb(213, 178, 146));
        ds_map_add(global.colorTextMap, "~o~", make_color_rgb(242, 141, 49));
        ds_map_add(global.colorTextMap, "~p~", make_colour_rgb(152, 114, 236));
        ds_map_add(global.colorTextMap, "~dp~", make_colour_rgb(130, 72, 188));
        ds_map_add(global.colorTextMap, "~c~", make_colour_rgb(115, 192, 222));
    }
    else
    {
        global.colorTextMap = __dsDebuggerMapDestroy(global.colorTextMap);
    }
}
