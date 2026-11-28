function color_premultalpha(arg0, arg1)
{
    return make_color_rgb(ceil(color_get_red(arg0) * arg1), ceil(color_get_green(arg0) * arg1), ceil(color_get_blue(arg0) * arg1));
}
