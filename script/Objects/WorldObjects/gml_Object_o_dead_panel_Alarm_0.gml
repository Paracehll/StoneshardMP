deadSign = scr_guiCreateSimple(id, 6764, depth - 1);

with (deadSign)
{
    depth = other.depth - 1;
    text = ds_list_find_value(global.button_hover, 71);
    textColor = make_colour_rgb(158, 27, 49);
    textOffsetY = other.deadSignY;
}
