function scr_findMaskCenter(arg0 = id)
{
    with (arg0)
        return [bbox_left + ((bbox_right - bbox_left) / 2), bbox_top + ((bbox_bottom - bbox_top) / 2)];
    
    return [x, y];
}
