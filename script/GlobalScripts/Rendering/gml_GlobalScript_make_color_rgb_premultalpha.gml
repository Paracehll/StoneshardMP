function make_color_rgb_premultalpha(arg0, arg1, arg2, arg3)
{
    return make_color_rgb(ceil(arg0 * arg3), ceil(arg1 * arg3), ceil(arg2 * arg3));
}
