function scr_approach_color(arg0, arg1, arg2)
{
    return make_color_rgb(scr_approach(color_get_red(arg0), color_get_red(arg1), arg2), scr_approach(color_get_green(arg0), color_get_green(arg1), arg2), scr_approach(color_get_blue(arg0), color_get_blue(arg1), arg2));
}
