function scr_isInBoundsBBox(arg0, arg1, arg2, arg3)
{
    return bbox_left < arg2 && bbox_top < arg3 && bbox_right >= arg0 && bbox_bottom >= arg1;
}
