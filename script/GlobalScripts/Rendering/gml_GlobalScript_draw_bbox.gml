function draw_bbox(arg0 = 255, arg1 = true)
{
    var _colorPrevious = draw_get_color();
    draw_set_color(arg0);
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, arg1);
    draw_set_color(_colorPrevious);
}
